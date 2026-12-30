import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' show DmChannel;
import 'package:fluxer_app/core/providers/gateway/gateway_ready_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/dm/providers/dm_mute_provider.dart';
import 'package:fluxer_app/features/dm/providers/unread_dm_provider.dart';
import 'package:fluxer_app/features/guilds/providers/read_state_provider.dart';
import 'package:fluxer_app/features/guilds/providers/read_state_ready_provider.dart';
import 'package:fluxer_app/features/profile/providers/user_settings_status_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/notification_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/view_models/blocked_users_view_model.dart';

// Expose only one bit. Raw mention totals can include muted channels.
final desktopTrayUnreadProvider = Provider<bool>((ref) {
  if (!ref.watch(authStateProvider) ||
      (ref.watch(currentUserIdProvider) ?? '').isEmpty ||
      !ref.watch(gatewayReadyProvider) ||
      ref.watch(userSettingsStatusProvider.select((s) => s?.status)) == 'dnd') {
    return false;
  }
  final preferences = ref.watch(notificationPreferencesProvider);
  if (!preferences.notificationsEnabled ||
      !preferences.unreadMessageBadgeEnabled) {
    return false;
  }
  final guildUnread = ref.watch(
    guildReadStateProvider.select(
      (states) => states.values.any((entry) => entry.hasUnread),
    ),
  );
  // Readiness resets on account changes, before a fresh permission snapshot.
  if (!ref.watch(guildReadStateReadyProvider)) {
    return false;
  }
  if (guildUnread) {
    return true;
  }
  final dms = ref.watch(unreadDmChannelsProvider);
  if (!dms.loaded || dms.channels.isEmpty) {
    return false;
  }
  final muted = ref.watch(mutedDmChannelIdsProvider);
  final blocked = ref.watch(blockedUsersViewModelProvider);
  if (muted is! AsyncData<Set<String>> || blocked is! AsyncData) {
    return false;
  }
  return hasTrayDirectMessages(
    dms.channels,
    muted.requireValue,
    blocked.requireValue.map((user) => user.id).toSet(),
  );
});

bool hasTrayDirectMessages(
  Iterable<DmChannel> unread,
  Set<String> muted,
  Set<String> blocked,
) => unread.any(
  (dm) =>
      !muted.contains(dm.id) &&
      !blocked.contains(dm.recipientId) &&
      !blocked.contains(dm.lastMessageAuthorId),
);
