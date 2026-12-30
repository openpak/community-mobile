import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart' show BuildContext;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/build/app_diagnostic_clipboard_text.dart';
import 'package:fluxer_app/core/desktop/updater/oxygen_update_provider.dart';
import 'package:fluxer_app/core/desktop/window/desktop_relaunch.dart';
import 'package:fluxer_app/core/providers/app_runtime_info_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/router/community_home.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/router/route_names.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/auth/presentation/sheets/account_switcher_sheet.dart';
import 'package:fluxer_app/features/notifications/presentation/mark_inbox_read.dart';
import 'package:fluxer_app/features/profile/providers/user_status_service.dart';
import 'package:fluxer_app/features/settings/presentation/user_settings_modal.dart';
import 'package:fluxer_app/features/shell/navigation/drawer_navigation_coordinator.dart';
import 'package:fluxer_app/features/voice/providers/call_announcer_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';

class DesktopTrayActions {
  DesktopTrayActions(
    this._container, {
    required this.showWindow,
    required this.quit,
  }) : _auth = _container.listen(authStateProvider, (_, _) {});

  // Native menu callbacks can arrive after the application has closed.
  final ProviderSubscription<bool> _auth;
  final ProviderContainer _container;
  final VoidCallback showWindow;
  final VoidCallback quit;

  void openSettings() {
    final BuildContext? context = _shownRootContext();
    if (context != null) {
      unawaited(UserSettingsModal.show(context));
    }
  }

  void openAccountSwitcher() {
    final BuildContext? context = _shownRootContext();
    if (context != null) {
      unawaited(AccountSwitcherSheet.show(context));
    }
  }

  void setStatus(PresenceStatus status) {
    unawaited(
      _container
          .read(userStatusServiceProvider)
          .setPresenceStatus(status: status)
          .catchError((Object error) {
            talker.warning('[DesktopTray] Failed to set status: $error');
          }),
    );
  }

  bool isCurrent(String userId) =>
      !_auth.closed &&
      _auth.read() &&
      _container.read(currentUserIdProvider) == userId;

  void openDms() {
    showWindow();
    DrawerNavigationCoordinator.navigateToContent(_container, RoutePaths.me);
  }

  Future<void> openUpdates(String userId) async {
    if (!isCurrent(userId)) {
      return;
    }
    showWindow();
    try {
      final router = _container.read(fluxerRouterProvider);
      final before = router.state.uri;
      final target = await communityHome(
        _container.read(fluxerDatabaseProvider),
        userId,
      );
      if (isCurrent(userId) &&
          identical(router, _container.read(fluxerRouterProvider)) &&
          router.state.uri == before) {
        DrawerNavigationCoordinator.navigateToContent(_container, target);
      }
    } on Object {
      talker.warning('[DesktopTray] Updates unavailable');
    }
  }

  Future<void> markInboxRead(String userId) async {
    if (!isCurrent(userId)) {
      return;
    }
    final context = _shownRootContext();
    if (context == null) {
      return;
    }
    try {
      await confirmAndMarkInboxRead(context, _container, userId);
    } on Object {
      talker.warning('[DesktopTray] Could not mark inbox read');
    }
  }

  void toggleMute() {
    unawaited(() async {
      await _container.read(voiceSessionProvider.notifier).toggleSelfMute();
      _container.read(voiceCallAnnouncerProvider.notifier).announceSelfMute();
    }());
  }

  void toggleDeafen() {
    unawaited(() async {
      await _container.read(voiceSessionProvider.notifier).toggleSelfDeafen();
      _container.read(voiceCallAnnouncerProvider.notifier).announceSelfDeafen();
    }());
  }

  void disconnectVoice() {
    unawaited(_container.read(voiceSessionProvider.notifier).leaveVoice());
  }

  void applyUpdate() {
    unawaited(_container.read(oxygenUpdateProvider.notifier).applyUpdate());
  }

  void checkForUpdates() {
    unawaited(
      _container
          .read(oxygenUpdateProvider.notifier)
          .checkForUpdates(force: true),
    );
  }

  Future<void> copyBuildInfo() async {
    try {
      final AppRuntimeInfo info = await _container.read(
        appRuntimeInfoProvider.future,
      );
      await Clipboard.setData(
        ClipboardData(text: formatAppDiagnosticClipboardText(info)),
      );
    } on Object catch (error) {
      talker.warning('[DesktopTray] Failed to copy build info: $error');
    }
  }

  Future<void> restart() => relaunchDesktopApp(quit: quit);

  BuildContext? _shownRootContext() {
    showWindow();
    final BuildContext? context = rootNavigatorKey.currentContext;
    if (context == null || !context.mounted) {
      return null;
    }
    return context;
  }
}
