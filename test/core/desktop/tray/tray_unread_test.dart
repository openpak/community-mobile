import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' show DmChannel;
import 'package:fluxer_app/core/desktop/tray/tray_icon.dart';
import 'package:fluxer_app/core/desktop/tray/tray_unread.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_ready_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/guilds/providers/read_state_provider.dart';
import 'package:fluxer_app/features/guilds/providers/read_state_ready_provider.dart';
import 'package:fluxer_app/features/profile/providers/user_settings_status_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/notification_preferences_provider.dart';
import 'package:fluxer_dart/export.dart' show UserSettingsResponse;
import 'package:image/image.dart' as img;

class _Status extends Fake implements UserSettingsResponse {
  _Status(this.status);
  @override
  final String status;
}

ProviderContainer _session({
  String status = 'online',
  bool enabled = true,
  bool badges = true,
}) {
  final container = ProviderContainer(
    overrides: [
      userSettingsStatusProvider.overrideWithValue(_Status(status)),
      notificationPreferencesProvider.overrideWithBuild(
        (ref, notifier) => NotificationPreferencesState(
          notificationsEnabled: enabled,
          unreadMessageBadgeEnabled: badges,
        ),
      ),
      guildReadStateProvider.overrideWithBuild(
        (ref, notifier) => const {
          'guild': GuildReadStateEntry(
            hasUnread: true,
            hasPlainUnread: true,
            mentionCount: 0,
            mentionCountByChannel: {},
            unreadChannelId: 'private',
            sentinel: 0,
          ),
        },
      ),
    ],
  );
  addTearDown(container.dispose);
  container.read(currentUserIdProvider.notifier).set('alice');
  container.read(authStateProvider.notifier).setAuthenticated(value: true);
  container.read(gatewayReadyProvider.notifier).setReady();
  container.read(guildReadStateReadyProvider.notifier).markReady();
  return container;
}

void main() {
  test('account change, gateway reset and logout clear the marker', () {
    final session = _session();
    bool dot() => session.read(desktopTrayUnreadProvider);
    expect(dot(), isTrue);
    session.read(currentUserIdProvider.notifier).set('bob');
    expect(dot(), isFalse);
    session.read(guildReadStateReadyProvider.notifier).markReady();
    expect(dot(), isTrue);
    session.read(gatewayReadyProvider.notifier).reset();
    expect(dot(), isFalse);
    session.read(gatewayReadyProvider.notifier).setReady();
    expect(dot(), isTrue);
    session.read(authStateProvider.notifier).setAuthenticated(value: false);
    expect(dot(), isFalse);
  });
  test('DND and device preferences suppress the dot', () {
    for (final session in [
      _session(status: 'dnd'),
      _session(enabled: false),
      _session(badges: false),
    ]) {
      expect(session.read(desktopTrayUnreadProvider), isFalse);
    }
  });
  test('exclude muted chats, blocked contacts and blocked last authors', () {
    final dm = DmChannel(
      id: 'chat',
      type: 1,
      recipientId: 'bob',
      recipientCount: 1,
      recipientIds: '[]',
      nicksJson: '{}',
      lastMessage: 'secret',
      lastMessageTime: DateTime.utc(2026),
      unreadCount: 1,
      nsfw: false,
      lastMessageAuthorId: 'sam',
    );
    expect(hasTrayDirectMessages([dm], {}, {}), isTrue);
    expect(hasTrayDirectMessages([dm], {'chat'}, {}), isFalse);
    expect(hasTrayDirectMessages([dm], {}, {'bob'}), isFalse);
    expect(hasTrayDirectMessages([dm], {}, {'sam'}), isFalse);
    expect(hasTrayDirectMessages([], {}, {}), isFalse);
  });
  test('dot has a transparent outline and preserves the center', () {
    for (final template in [true, false]) {
      final icon = img.Image(width: 100, height: 100, numChannels: 4);
      img.fill(icon, color: img.ColorRgba8(0, 0, 0, 255));
      paintTrayUnreadDot(icon, template: template);
      expect(icon.getPixel(82, 17).r, 255);
      expect(icon.getPixel(82, 17).g, template ? 255 : 76);
      expect(icon.getPixel(62, 17).a, 0);
      expect(icon.getPixel(50, 50).a, 255);
      expect(icon.getPixel(50, 50).r, 0);
    }
  });
}
