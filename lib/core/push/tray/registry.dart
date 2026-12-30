import 'package:fluxer_app/core/push/notification/payload.dart';
import 'package:fluxer_app/features/channels/data/read_state_utils.dart';

const int kPushTrayRegistryMaxEntries = 64;
const int kPushTrayDrainBatchSize = 8;

typedef TrayChannel = ({String? userId, String channelId});

final class PushTrayRegistry {
  final Map<TrayChannel, String> _readThroughByChannel =
      <TrayChannel, String>{};
  final List<TrayChannel> _insertionOrder = <TrayChannel>[];

  void markChannelRead(
    String channelId,
    String upToMessageId, {
    String? userId,
  }) {
    if (channelId.isEmpty || upToMessageId.isEmpty) {
      return;
    }
    final key = (userId: userId, channelId: channelId);
    final String? existing = _readThroughByChannel[key];
    if (existing != null) {
      if (compareSnowflakeIds(upToMessageId, existing) > 0) {
        _readThroughByChannel[key] = upToMessageId;
      }
      return;
    }
    while (_readThroughByChannel.length >= kPushTrayRegistryMaxEntries &&
        _insertionOrder.isNotEmpty) {
      final TrayChannel evicted = _insertionOrder.removeAt(0);
      _readThroughByChannel.remove(evicted);
    }
    if (_readThroughByChannel.length >= kPushTrayRegistryMaxEntries) {
      return;
    }
    _insertionOrder.add(key);
    _readThroughByChannel[key] = upToMessageId;
  }

  void markForegroundPushSuppressed(Map<String, String> payload) {
    final String? channelId = resolvePushChannelId(payload);
    final String? messageId = payload['message_id'];
    if (channelId == null || messageId == null || messageId.isEmpty) {
      return;
    }
    markChannelRead(channelId, messageId, userId: payload['target_user_id']);
  }

  List<MapEntry<TrayChannel, String>> drain() {
    if (_readThroughByChannel.isEmpty) {
      return const <MapEntry<TrayChannel, String>>[];
    }
    final List<MapEntry<TrayChannel, String>> entries = _readThroughByChannel
        .entries
        .toList(growable: false);
    _readThroughByChannel.clear();
    _insertionOrder.clear();
    return entries;
  }
}
