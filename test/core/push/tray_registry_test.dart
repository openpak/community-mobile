import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/push/tray/registry.dart';

void main() {
  group('PushTrayRegistry', () {
    test('merges read-through to max snowflake per channel', () {
      const String channelId = '1234567890123456789';
      const String older = '1234567890123456780';
      const String newer = '1234567890123456790';
      final PushTrayRegistry registry = PushTrayRegistry()
        ..markChannelRead(channelId, newer)
        ..markChannelRead(channelId, older);
      final List<MapEntry<TrayChannel, String>> drained = registry.drain();
      expect(drained, hasLength(1));
      expect(drained.single.key.channelId, channelId);
      expect(drained.single.value, newer);
      expect(registry.drain(), isEmpty);
    });

    test('reads and suppressed alerts retain the recipient per channel', () {
      final registry = PushTrayRegistry()
        ..markChannelRead('42', '120', userId: '1')
        ..markForegroundPushSuppressed({
          'channel_id': '42',
          'message_id': '110',
          'target_user_id': '2',
        });
      expect(Map.fromEntries(registry.drain()), {
        (channelId: '42', userId: '1'): '120',
        (channelId: '42', userId: '2'): '110',
      });
    });

    test('drain clears entries', () {
      final PushTrayRegistry registry = PushTrayRegistry()
        ..markChannelRead('1', '10')
        ..markChannelRead('2', '20');
      expect(registry.drain(), hasLength(2));
      expect(registry.drain(), isEmpty);
    });

    test('markForegroundPushSuppressed reads channel and message ids', () {
      final PushTrayRegistry registry = PushTrayRegistry()
        ..markForegroundPushSuppressed(<String, String>{
          'channel_id': '42',
          'message_id': '99',
        });
      final List<MapEntry<TrayChannel, String>> drained = registry.drain();
      expect(drained.single.key.channelId, '42');
      expect(drained.single.value, '99');
    });

    test('evicts oldest when over capacity', () {
      final PushTrayRegistry registry = PushTrayRegistry();
      for (var i = 0; i < kPushTrayRegistryMaxEntries; i++) {
        registry.markChannelRead('c$i', '${i + 1}');
      }
      registry.markChannelRead('overflow', '9999');
      final List<MapEntry<TrayChannel, String>> drained = registry.drain();
      expect(drained, hasLength(kPushTrayRegistryMaxEntries));
      expect(drained.any((e) => e.key.channelId == 'c0'), isFalse);
      expect(drained.any((e) => e.key.channelId == 'overflow'), isTrue);
    });
  });
}
