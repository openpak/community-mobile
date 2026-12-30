import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/push/unified_push/account_index.dart';
import 'package:fluxer_app/core/push/unified_push/instance_id.dart';
import 'package:fluxer_app/core/push/unified_push/message_mapper.dart';
import 'package:fluxer_app/features/auth/data/token_storage.dart';
import 'package:unifiedpush/unifiedpush.dart' as up;

class _LockedStorage extends MapAuthTokenStorage {
  @override
  Future<List<({String userId, String apiBaseUrl})>> readAccountApiBases() {
    throw StateError('Locked');
  }
}

void main() {
  group('unifiedPushInstanceIdForApiBase', () {
    test('matches equivalent spellings of the same server', () {
      final String slashed = unifiedPushInstanceIdForApiBase(
        'https://fluxer.com/api/v1/',
      );
      final String plain = unifiedPushInstanceIdForApiBase(
        'https://fluxer.com/api/v1',
      );
      expect(slashed, plain);
      expect(slashed, isNotEmpty);
    });

    test('differs across servers', () {
      expect(
        unifiedPushInstanceIdForApiBase('https://fluxer.com/api/v1'),
        isNot(unifiedPushInstanceIdForApiBase('https://example.com/api/v1')),
      );
    });
  });

  group('hasUnifiedPushRecipient', () {
    const String base = 'https://community.openpak.org/api/v1';
    final String instance = unifiedPushInstanceIdForApiBase(base);
    late MapAuthTokenStorage storage;

    setUp(() {
      storage = MapAuthTokenStorage()
        ..tokens.addAll(<String, String>{
          '1': 'first',
          '2': 'second',
          '3': 'third',
        })
        ..apiBaseUrls.addAll(<String, String>{
          '1': '$base/',
          '2': base,
          '3': 'https://example.com/api/v1',
        });
    });

    Future<bool> accepts(String? target) => hasUnifiedPushRecipient(
      instanceId: instance,
      targetUserId: target,
      storage: storage,
    );

    test('rejects a matching registration for a different server', () async {
      expect(
        await hasUnifiedPushRecipient(
          instanceId: unifiedPushInstanceIdForApiBase(
            'https://example.com/api/v1',
          ),
          targetUserId: '3',
          storage: storage,
        ),
        isFalse,
      );
    });

    test('checks both the server and the addressed account', () async {
      expect(await accepts('1'), isTrue);
      expect(await accepts('2'), isTrue);
      expect(await accepts('3'), isFalse);
      expect(await accepts('4'), isFalse);
      expect(await accepts(null), isFalse);
      expect(await accepts(''), isFalse);
    });

    test('does not reassign delayed alerts to the last account', () async {
      await storage.deleteToken('1');
      expect(await accepts(null), isFalse);
      expect(await accepts('1'), isFalse);
      expect(await accepts('2'), isTrue);
      storage.tokens.clear();
      expect(await accepts('2'), isFalse);
    });

    test('drops alerts when storage is unavailable', () async {
      storage = _LockedStorage();
      expect(await accepts('1'), isFalse);
    });

    for (final String kind in <String>[
      'message',
      'notification_clear',
      'call_ring',
    ]) {
      test('checks the recipient of a mapped $kind after logout', () async {
        final data = <String, Object>{
          'channel_id': '10',
          'message_id': '11',
          'target_user_id': '1',
          if (kind != 'message') 'type': kind,
        };
        final String raw = jsonEncode(<String, Object>{
          'web_push': 8030,
          'data': data,
          'notification': <String, Object>{'data': data},
        });
        final mapped = mapUnifiedPushMessage(
          up.PushMessage(Uint8List.fromList(utf8.encode(raw)), true),
        );
        final String? target = mapped.payload['target_user_id'];
        expect(await accepts(target), isTrue);
        await storage.deleteToken('1');
        expect(await accepts(target), isFalse);
      });
    }
  });
}
