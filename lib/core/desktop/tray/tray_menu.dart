import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:fluxer_app/core/desktop/tray/status_icon.dart';
import 'package:fluxer_app/core/desktop/tray/tray_actions.dart';
import 'package:fluxer_app/core/desktop/tray/tray_state.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/profile/domain/presence_status_labels.dart';
import 'package:fluxer_app/features/profile/presentation/sheets/status_change_sheet.dart';
import 'package:fluxer_app/features/profile/providers/user_status_service.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';

List<StatusMenuEntry> buildDesktopTrayMenu({
  required DesktopTrayMenuState state,
  required String visibilityLabel,
  required VoidCallback onToggleWindow,
  required DesktopTrayActions actions,
}) {
  final _MenuBuilder builder = _MenuBuilder();
  builder
    ..item(builder.root, visibilityLabel, onToggleWindow)
    ..accountSection(state, actions)
    ..appSection(state, actions);
  return builder.root;
}

class _MenuBuilder {
  final List<StatusMenuEntry> root = <StatusMenuEntry>[];

  void item(
    List<StatusMenuEntry> target,
    String label,
    VoidCallback onClick, {
    bool? checked,
  }) {
    target.add(
      StatusMenuAction(
        label: label,
        checked: checked,
        onSelected: () => _runMenuAction(onClick),
      ),
    );
  }

  List<StatusMenuEntry> submenu(String label) {
    final List<StatusMenuEntry> entries = <StatusMenuEntry>[];
    root.add(StatusMenuSubmenu(label: label, entries: entries));
    return entries;
  }

  void separator(List<StatusMenuEntry> target) {
    target.add(const StatusMenuSeparator());
  }

  void accountSection(DesktopTrayMenuState state, DesktopTrayActions actions) {
    final userId = state.userId;
    if (userId == null || userId.isEmpty) {
      return;
    }
    final FluxerLocalizations l10n = state.l10n;
    void scoped(String label, VoidCallback run, {bool? checked}) {
      item(root, label, () {
        if (actions.isCurrent(userId)) {
          run();
        }
      }, checked: checked);
    }

    scoped('Updates', () => unawaited(actions.openUpdates(userId)));
    scoped(l10n.dmListDirectMessagesTitle, actions.openDms);
    scoped(
      l10n.keybindActionMarkAllInboxRead,
      () => unawaited(actions.markInboxRead(userId)),
    );
    separator(root);
    final muted = state.presenceStatus == 'dnd';
    scoped(
      l10n.statusDnd,
      () =>
          actions.setStatus(muted ? PresenceStatus.online : PresenceStatus.dnd),
      checked: muted,
    );
    separator(root);
    final List<StatusMenuEntry> statusMenu = submenu(l10n.desktopTrayStatus);
    for (final PresenceStatus status in kSelectablePresenceStatuses) {
      final String value = status.json ?? 'online';
      item(statusMenu, presenceStatusLabel(value, l10n), () {
        if (actions.isCurrent(userId)) {
          actions.setStatus(status);
        }
      }, checked: state.presenceStatus == value);
    }
    scoped(l10n.desktopTrayAccounts, actions.openAccountSwitcher);
    scoped(l10n.desktopTrayOpenSettings, actions.openSettings);
    if (state.inVoice) {
      separator(root);
      scoped(
        state.selfMute ? l10n.desktopTrayUnmuteMic : l10n.desktopTrayMuteMic,
        actions.toggleMute,
      );
      scoped(
        state.selfDeaf ? l10n.desktopTrayUndeafen : l10n.desktopTrayDeafen,
        actions.toggleDeafen,
      );
      scoped(l10n.desktopTrayDisconnectVoice, actions.disconnectVoice);
    }
  }

  void appSection(DesktopTrayMenuState state, DesktopTrayActions actions) {
    final FluxerLocalizations l10n = state.l10n;
    separator(root);
    if (state.updaterEnabled) {
      if (state.updateAvailable) {
        item(
          root,
          l10n.desktopTrayUpdateNow(state.productName),
          actions.applyUpdate,
        );
      }
      item(root, l10n.desktopTrayCheckForUpdates, actions.checkForUpdates);
    }
    item(
      root,
      l10n.desktopTrayCopyBuildInfo,
      () => unawaited(actions.copyBuildInfo()),
    );
    separator(root);
    item(
      root,
      l10n.desktopTrayRestart(state.productName),
      () => unawaited(actions.restart()),
    );
    item(root, l10n.desktopTrayQuit(state.productName), actions.quit);
  }
}

void _runMenuAction(VoidCallback action) {
  void run() {
    try {
      action();
    } on Object catch (error, stackTrace) {
      talker.error('[DesktopTray] Menu action failed', error, stackTrace);
    }
  }

  if (Platform.isLinux) {
    Timer(const Duration(milliseconds: 25), run);
  } else {
    Timer.run(run);
  }
}
