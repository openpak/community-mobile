import 'package:fluxer_app/core/community_ids.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';

// The app is pinned to the OpenPak instance. Never infer identity from a
// display name, avatar, guild nickname, forwarded post or webhook payload.
extension CommunityPublication on Message {
  bool get isOfficialUpdate =>
      channelId == communityUpdatesId &&
      authorId == communityPakkaId &&
      authorIsBot &&
      !authorIsSystem &&
      webhookId == null &&
      deliveryState == MessageDeliveryState.sent &&
      type == 0 &&
      !isCrosspostCopy &&
      !isForwarded &&
      messageReference == null &&
      messageSnapshots.isEmpty;
}
