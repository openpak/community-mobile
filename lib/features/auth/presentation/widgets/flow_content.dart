import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart' show DioException;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/api/transient_network_error.dart';
import 'package:fluxer_app/core/providers/instance/well_known_provider.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/auth/presentation/mfa_screen.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/account_closure_notice_alert.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/community_appeal.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/community_connecting.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/ip_authorization_screen.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/sso_button.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/suspended_account_screen.dart';
import 'package:fluxer_app/features/auth/providers/account_closure_notice_provider.dart';
import 'package:fluxer_app/features/auth/providers/instance_snapshot_provider.dart';
import 'package:fluxer_app/features/auth/providers/login_view_model.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

final StreamProvider<bool> communityNetworkProvider =
    StreamProvider.autoDispose<bool>((ref) {
      return Connectivity().onConnectivityChanged
          .map((results) => results.any((r) => r != ConnectivityResult.none))
          .distinct();
    });

class AuthFlowContent extends ConsumerWidget {
  const AuthFlowContent({this.heading, super.key});

  final String? heading;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final LoginViewState vm = ref.watch(loginViewModelProvider);
    final LoginViewModel notifier = ref.read(loginViewModelProvider.notifier);

    if (vm.mfaChallenge != null) {
      return MfaScreen(
        challenge: vm.mfaChallenge!,
        onAuthorized: () => unawaited(notifier.completeMfa()),
        onBack: notifier.clearMfaChallenge,
      );
    }

    if (vm.ipAuthChallenge != null) {
      return IpAuthorizationScreen(
        challenge: vm.ipAuthChallenge!,
        onAuthorized: () => unawaited(notifier.completeIpAuth()),
        onBack: notifier.clearIpAuthChallenge,
      );
    }

    if (vm.accountRestricted) {
      return SuspendedAccountScreen(
        notice: vm.enforcementNotice,
        onBack: notifier.clearAccountRestriction,
      );
    }

    final AccountClosureNotice? closure = ref.watch(
      pendingAccountClosureNoticeProvider,
    );
    final discovery = ref.watch(wellKnownProvider);
    if (!discovery.hasValue) {
      ref.listen(communityNetworkProvider, (previous, next) {
        if ((previous?.asData?.value ?? true) ||
            !(next.asData?.value ?? false)) {
          return;
        }
        final current = ref.read(wellKnownProvider);
        final error = current.error;
        if (!current.isLoading &&
            !current.hasValue &&
            error is DioException &&
            error.response == null &&
            isTransientNetworkError(error)) {
          ref.invalidate(wellKnownProvider);
        }
      });
    }
    if (discovery.isLoading) {
      return CommunityConnecting(
        onRetry: () => ref.invalidate(wellKnownProvider),
      );
    }
    if (discovery.hasError || !ref.watch(isAuthInstanceSsoEnabledProvider)) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            isCommunityRouteClosed(discovery.error)
                ? communityClosedMessage
                : FluxerLocalizations.of(
                    context,
                  ).openPakOpenPakCommunitySignInIsUnavailable,
            textAlign: TextAlign.center,
          ),
          TextButton(
            onPressed: () => unawaited(
              ref.read(wellKnownProvider.notifier).refresh(silent: false),
            ),
            child: Text(FluxerLocalizations.of(context).retry),
          ),
          const CommunityAppeal(),
        ],
      );
    }
    const Widget form = SsoLoginPanel();
    if (closure == null) {
      return form;
    }
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AccountClosureNoticeAlert(notice: closure),
        SizedBox(height: context.layout.s6),
        form,
      ],
    );
  }
}
