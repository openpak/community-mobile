import 'package:fluxer_app/core/community_ids.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/router/route_names.dart';
import 'package:fluxer_app/features/channels/data/unread_permission_utils.dart';

export 'package:fluxer_app/core/community_ids.dart'
    show communityGuildId, communityUpdatesId;

Future<String> communityHome(FluxerDatabase db, String? userId) async {
  if (userId == null || userId.isEmpty) {
    return RoutePaths.meFriends;
  }
  final channel = await db.channelDao.getChannelById(communityUpdatesId);
  if (channel == null ||
      channel.guildId != communityGuildId ||
      (channel.type != 0 && channel.type != 5)) {
    return RoutePaths.meFriends;
  }
  // The unread counter can be optimistic while role data is missing.
  // Never auto-open a channel based on that provisional answer.
  final everyone = await db.roleDao.getRoleById(communityGuildId);
  if (everyone == null || everyone.guildId != communityGuildId) {
    return RoutePaths.meFriends;
  }
  final access = await evaluateChannelUnreadPermission(
    database: db,
    channel: channel,
    currentUserId: userId,
  );
  return access.isDefinitive && access.canRead
      ? RoutePaths.guildChannel(communityGuildId, communityUpdatesId)
      : RoutePaths.meFriends;
}
