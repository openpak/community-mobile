import 'package:flutter/material.dart';
import 'package:fluxer_app/core/local_settings/local_setting_keys.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store.dart';

class TrayClosePrompt {
  bool _showing = false;

  Future<void> request({
    required BuildContext? context,
    required LocalSettingsStore store,
    required bool Function() canHide,
    required VoidCallback hide,
    required VoidCallback quit,
  }) async {
    if (_showing || !canHide()) return;
    const key = LocalSettingKeys.desktopTrayCloseExplained;
    if (store.read(key)) {
      hide();
      return;
    }
    if (context == null || !context.mounted) return;
    _showing = true;
    try {
      final keepRunning = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          constraints: const BoxConstraints(maxWidth: 480),
          scrollable: true,
          title: const Text('Keep Community running?'),
          content: const Text(
            'Closing the window keeps Community running in the background. '
            'Use the OpenPak icon in the tray or menu bar to reopen it or quit. '
            'You can change this in Desktop settings.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Quit now'),
            ),
            FilledButton(
              autofocus: true,
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Keep running'),
            ),
          ],
        ),
      );
      if (keepRunning == false) {
        quit();
      } else if (keepRunning == true && canHide()) {
        store.write(key, true);
        hide();
      }
    } finally {
      _showing = false;
    }
  }
}
