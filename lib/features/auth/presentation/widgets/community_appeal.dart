import 'dart:async';

import 'package:fluxer_app/features/ui/modal/fluxer_modal.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

const communityContact = 'contact@openpak.org';

/// Available even when the account cannot sign in or discovery is offline.
class CommunityAppeal extends StatelessWidget {
  const CommunityAppeal({this.compose, super.key});

  final Future<bool> Function(Uri)? compose;

  Future<void> _open(BuildContext context) async {
    final strings = FluxerLocalizations.of(context);
    final bool? email = await FluxerModal.show<bool>(
      context,
      title: strings.suspendedHowToAppeal,
      builder: (context, close) =>
          SelectableText(strings.suspendedAppealNoDeadline(communityContact)),
      actionsBuilder: (pop) => [
        TextButton(onPressed: () => pop(false), child: Text(strings.uiClose)),
        TextButton(onPressed: () => pop(true), child: Text(strings.email)),
      ],
    );
    if (email != true || !context.mounted) {
      return;
    }
    // Never include account identifiers, evidence or a session in the URI.
    final address = Uri(scheme: 'mailto', path: communityContact);
    try {
      if (await (compose?.call(address) ??
          launchUrl(address, mode: LaunchMode.externalApplication))) {
        return;
      }
    } on Exception {
      // A mail app is optional on the device.
    }
    if (context.mounted) {
      await FluxerModal.show<void>(
        context,
        title: strings.suspendedHowToAppeal,
        builder: (context, close) => const SelectableText(communityContact),
        actionsBuilder: (pop) => [
          TextButton(onPressed: () => pop(), child: Text(strings.uiClose)),
        ],
      );
    }
  }

  @override
  Widget build(BuildContext context) => TextButton(
    onPressed: () => unawaited(_open(context)),
    child: Text(FluxerLocalizations.of(context).suspendedHowToAppeal),
  );
}
