import 'dart:async';

import 'package:fluxer_app/core/instance/openpak_policy.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

/// Leave automatic discovery running, but give a slow connection a way out.
class CommunityConnecting extends StatefulWidget {
  const CommunityConnecting({required this.onRetry, super.key});

  final VoidCallback onRetry;

  @override
  State<CommunityConnecting> createState() => _CommunityConnectingState();
}

class _CommunityConnectingState extends State<CommunityConnecting> {
  late Timer _timer;
  bool _slow = false;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer = Timer(const Duration(seconds: 8), () {
      setState(() => _slow = true);
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  void _retry() {
    if (!_slow) {
      return;
    }
    setState(() => _slow = false);
    _startTimer();
    widget.onRetry();
  }

  @override
  Widget build(BuildContext context) {
    if (!_slow) {
      return const Center(child: CircularProgressIndicator());
    }
    final strings = FluxerLocalizations.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Semantics(
          liveRegion: true,
          child: Text(
            strings.splashGatewayUnreachable(OpenPakPolicy.host),
            textAlign: TextAlign.center,
          ),
        ),
        TextButton(onPressed: _retry, child: Text(strings.retry)),
      ],
    );
  }
}
