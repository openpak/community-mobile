import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_provider.dart';
import 'package:fluxer_app/features/guilds/providers/guild_sync_provider.dart';
import 'package:fluxer_app/features/members/data/member_repository.dart';
import 'package:fluxer_app/features/members/providers/member_providers.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../helpers/open_test_database.dart';

class _FakeConnection extends Fake implements GatewayConnection {
  final incoming = StreamController<GatewayEvent>.broadcast();
  final sent = <LazyRequestSubscription>[];

  @override
  Future<void> dispose() => incoming.close();

  @override
  Stream<GatewayEvent> get events => incoming.stream;

  GatewayState current = GatewayState.connected;
  final List<String> syncedGuildIds = <String>[];

  @override
  GatewayState get state => current;

  @override
  void sendLazyRequest({
    required Map<String, LazyRequestSubscription> subscriptions,
  }) {
    sent.addAll(subscriptions.values);
    syncedGuildIds.addAll(subscriptions.keys);
  }
}

class _FakeMemberRepository extends Fake implements MemberRepository {}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late _FakeConnection connection;
  late ProviderContainer container;

  setUp(() {
    connection = _FakeConnection();
    addTearDown(connection.dispose);
    container = ProviderContainer(
      overrides: [
        fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
        gatewayConnectionProvider.overrideWithValue(connection),
        memberRepositoryProvider.overrideWithValue(_FakeMemberRepository()),
      ],
    );
    addTearDown(container.dispose);
  });

  test(
    'RESUMED activates a thread opened during reconnect exactly once',
    () async {
      SharedPreferences.setMockInitialValues({});
      container.read(gatewayEventListenerProvider);
      final guildSync = container.read(
        guildSyncProvider(readAccountUserId(container)).notifier,
      );
      connection.current = GatewayState.reconnecting;
      guildSync.syncIfNeeded('123');
      expect(connection.sent, isEmpty);
      connection.current = GatewayState.connected;
      connection.incoming.add(const ResumedEvent());
      await pumpEventQueue();
      expect(connection.syncedGuildIds, ['123']);
      expect(connection.sent.single.active, isTrue);
      expect(connection.sent.single.threads, isTrue);
      connection.incoming.add(const ResumedEvent());
      await pumpEventQueue();
      expect(connection.syncedGuildIds, ['123']);
    },
  );

  test('sync requested before the socket connects is sent after READY', () {
    final GuildSync guildSync = container.read(
      guildSyncProvider(readAccountUserId(container)).notifier,
    );
    connection.current = GatewayState.connecting;
    guildSync.syncIfNeeded('g1');
    expect(connection.syncedGuildIds, isEmpty);

    connection.current = GatewayState.connected;
    guildSync
      ..clearAll()
      ..flushPending();

    expect(connection.syncedGuildIds, <String>['g1']);
  });

  test('own member resync is sent when the guild was already synced', () {
    final GuildSync guildSync =
        container.read(guildSyncProvider(readAccountUserId(container)).notifier)
          ..syncIfNeeded('g1')
          ..requestOwnMemberSync('g1');

    expect(guildSync.state, <String>{'g1'});
    expect(connection.syncedGuildIds, <String>['g1', 'g1']);
  });

  test('repeated own member requests send one resync', () {
    container.read(guildSyncProvider(readAccountUserId(container)).notifier)
      ..requestOwnMemberSync('g1')
      ..requestOwnMemberSync('g1');

    expect(connection.syncedGuildIds, <String>['g1']);
  });

  test('own member lost again after being seen sends another resync', () {
    container.read(guildSyncProvider(readAccountUserId(container)).notifier)
      ..requestOwnMemberSync('g1')
      ..ownMemberPresent('g1')
      ..requestOwnMemberSync('g1');

    expect(connection.syncedGuildIds, <String>['g1', 'g1']);
  });

  test('a forgotten guild is synced again on the next request', () {
    container.read(guildSyncProvider(readAccountUserId(container)).notifier)
      ..syncIfNeeded('g1')
      ..forget('g1')
      ..syncIfNeeded('g1');

    expect(connection.syncedGuildIds, <String>['g1', 'g1']);
  });
}
