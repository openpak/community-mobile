import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/instance/config_snapshot.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/push/notification/pending_path_provider.dart';
import 'package:fluxer_app/core/push/notification/tap_handler.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/router/pending_app_location.dart';
import 'package:fluxer_app/core/router/pre_reconnecting_location_provider.dart';
import 'package:fluxer_app/features/auth/data/auth_repository.dart';
import 'package:fluxer_app/features/auth/data/token_storage.dart';
import 'package:fluxer_app/features/auth/providers/account_manager_provider.dart';
import 'package:fluxer_app/features/auth/providers/auth_providers.dart';
import 'package:fluxer_dart/export.dart';

import '../../helpers/open_test_database.dart';

class _RecordingAccountManager extends AccountManager {
  final List<String> switched = <String>[];
  @visibleForTesting
  int loads = 0;
  Completer<void>? beforeLoad;
  Completer<void>? beforeSwitch;
  bool failSwitch = false;

  @override
  Future<void> loadAccounts() async {
    await beforeLoad?.future;
    await super.loadAccounts();
    loads++;
  }

  @override
  Future<void> switchToAccount(
    String userId, {
    bool ignoreIfPending = false,
  }) async {
    switched.add(userId);
    await beforeSwitch?.future;
    if (failSwitch) {
      throw StateError('switch failed');
    }
  }
}

Future<void> _waitUntil(
  bool Function() ready, {
  Duration timeout = const Duration(seconds: 2),
}) async {
  final DateTime deadline = DateTime.now().add(timeout);
  while (!ready() && DateTime.now().isBefore(deadline)) {
    await Future<void>.delayed(const Duration(milliseconds: 10));
  }
}

Future<ProviderContainer> _withSecondAccount(
  _RecordingAccountManager accounts,
) async {
  final FluxerDatabase db = openTestDatabase();
  final MapAuthTokenStorage tokens = MapAuthTokenStorage();
  await db.authSessionDao.saveSessionMetadata(
    userId: 'user-b',
    username: 'bob',
  );
  await tokens.saveToken(userId: 'user-b', token: 'token-b');
  final ProviderContainer container = ProviderContainer(
    overrides: [
      fluxerDatabaseProvider.overrideWithValue(db),
      authTokenStorageProvider.overrideWithValue(tokens),
      authRepositoryProvider.overrideWithValue(
        AuthRepository(
          FluxerClient(Dio(BaseOptions(baseUrl: 'https://fluxer.com/api/v1'))),
          db,
          tokens,
          readInstanceSnapshot: InstanceConfigSnapshot.officialDefault,
        ),
      ),
      accountManagerProvider.overrideWith(() => accounts),
    ],
  );
  addTearDown(container.dispose);
  container.read(currentUserIdProvider.notifier).set('user-a');
  return container;
}

void _tap(ProviderContainer container, String user, String channel) {
  container.read(pushNotificationTapHandlerProvider.notifier).handlePayload(
    <String, String>{'url': '/channels/@me/$channel', 'target_user_id': user},
  );
}

class _PendingStore implements PendingAppLocationStore {
  String? value;

  @override
  Future<String?> read() async => value;

  @override
  Future<void> write(String location) async {
    value = location;
  }

  @override
  Future<void> clear() async {
    value = null;
  }
}

void main() {
  for (final restored in ['user-b', 'user-a']) {
    test('cold DM tap while startup restores $restored', () async {
      final gate = Completer<void>();
      final accounts = _RecordingAccountManager()..beforeLoad = gate;
      final container = await _withSecondAccount(accounts);
      container.invalidate(currentUserIdProvider);
      expect(container.read(currentUserIdProvider), isNull);
      container
          .read(pushNotificationTapHandlerProvider.notifier)
          .handlePayloadJson(
            '{"channel_id":"42","message_id":"125","guild_id":"@me","target_user_id":"user-b"}',
          );
      container.read(currentUserIdProvider.notifier).set(restored);
      gate.complete();
      await _waitUntil(() => accounts.loads > 0);
      expect(accounts.loads, 1);
      expect(accounts.switched, isEmpty);
      final pending = container.read(pendingPushNotificationPathProvider);
      if (restored == 'user-b') {
        expect(pending?.accountUserId, 'user-b');
        expect(pending?.path, '/channels/@me/42/125');
        final db = container.read(fluxerDatabaseProvider);
        await db.dmChannelDao.upsertDmChannels([
          DmChannelsCompanion.insert(id: '42', recipientId: 'friend'),
        ]);
        container
            .read(authStateProvider.notifier)
            .setAuthenticated(value: true);
        final location = PendingAppLocation(store: _PendingStore());
        addTearDown(location.dispose);
        final redirect = await container
            .read(preReconnectingLocationProvider.notifier)
            .resolveForActiveAccount(db, launch: true, pending: location);
        expect(redirect, '/channels/@me/42/125');
        expect(container.read(pendingPushNotificationPathProvider), isNull);
      } else {
        expect(pending, isNull);
      }
    });
  }

  test('a newer tap supersedes a pending account lookup', () async {
    final gate = Completer<void>();
    final accounts = _RecordingAccountManager()..beforeLoad = gate;
    final container = await _withSecondAccount(accounts);
    _tap(container, 'user-b', '111');
    _tap(container, 'user-a', '222');
    gate.complete();
    await _waitUntil(() => accounts.loads > 0);
    expect(accounts.loads, 1);
    expect(accounts.switched, isEmpty);
    expect(
      container.read(pendingPushNotificationPathProvider)?.path,
      '/channels/@me/222',
    );
  });

  test('sign-out cancels an outstanding notification lookup', () async {
    final gate = Completer<void>();
    final accounts = _RecordingAccountManager()..beforeLoad = gate;
    final container = await _withSecondAccount(accounts);
    _tap(container, 'user-b', '111');
    container.invalidate(currentUserIdProvider);
    gate.complete();
    await _waitUntil(() => accounts.loads > 0);
    expect(accounts.loads, 1);
    expect(accounts.switched, isEmpty);
    expect(container.read(pendingPushNotificationPathProvider), isNull);
  });

  test('failed account change discards its pending conversation', () async {
    final accounts = _RecordingAccountManager()..failSwitch = true;
    final container = await _withSecondAccount(accounts);
    _tap(container, 'user-b', '111');
    await _waitUntil(() => accounts.switched.isNotEmpty);
    expect(accounts.switched, ['user-b']);
    expect(container.read(pendingPushNotificationPathProvider), isNull);
  });

  test('late switch failure leaves a newer route intact', () async {
    final gate = Completer<void>();
    final accounts = _RecordingAccountManager()
      ..beforeSwitch = gate
      ..failSwitch = true;
    final container = await _withSecondAccount(accounts);
    _tap(container, 'user-b', '111');
    await _waitUntil(() => accounts.switched.isNotEmpty);
    expect(accounts.switched, ['user-b']);
    _tap(container, 'user-a', '222');
    gate.complete();
    await Future<void>.delayed(Duration.zero);
    expect(
      container.read(pendingPushNotificationPathProvider)?.path,
      '/channels/@me/222',
    );
  });

  test('cross-account tap switches when accounts are not loaded yet', () async {
    final accounts = _RecordingAccountManager();
    final container = await _withSecondAccount(accounts);
    expect(container.read(accountManagerProvider).accounts, isEmpty);

    container.read(pushNotificationTapHandlerProvider.notifier).handlePayload(
      <String, String>{
        'url': '/channels/@me/dm-1/msg-9',
        'target_user_id': 'user-b',
      },
    );

    await _waitUntil(() => accounts.switched.isNotEmpty);
    expect(accounts.switched, <String>['user-b']);
    expect(
      container.read(pendingPushNotificationPathProvider)?.accountUserId,
      'user-b',
    );
    expect(
      container.read(pendingPushNotificationPathProvider)?.path,
      '/channels/@me/dm-1/msg-9',
    );
  });

  test('cross-account tap ignores a user that is not stored', () async {
    final FluxerDatabase db = openTestDatabase();
    final MapAuthTokenStorage tokens = MapAuthTokenStorage();
    final _RecordingAccountManager accounts = _RecordingAccountManager();
    final ProviderContainer container = ProviderContainer(
      overrides: [
        fluxerDatabaseProvider.overrideWithValue(db),
        authTokenStorageProvider.overrideWithValue(tokens),
        authRepositoryProvider.overrideWithValue(
          AuthRepository(
            FluxerClient(
              Dio(BaseOptions(baseUrl: 'https://fluxer.com/api/v1')),
            ),
            db,
            tokens,
            readInstanceSnapshot: InstanceConfigSnapshot.officialDefault,
          ),
        ),
        accountManagerProvider.overrideWith(() => accounts),
      ],
    );
    addTearDown(container.dispose);
    container.read(currentUserIdProvider.notifier).set('user-a');

    container.read(pushNotificationTapHandlerProvider.notifier).handlePayload(
      <String, String>{
        'url': '/channels/@me/dm-1/msg-9',
        'target_user_id': 'missing',
      },
    );

    await _waitUntil(() => accounts.loads > 0);
    await Future<void>.delayed(const Duration(milliseconds: 50));
    expect(accounts.switched, isEmpty);
    expect(container.read(pendingPushNotificationPathProvider), isNull);
  });
}
