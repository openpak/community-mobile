import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/instance/config_snapshot.dart';
import 'package:fluxer_app/core/instance/endpoint_normalizer.dart';
import 'package:fluxer_app/core/instance/openpak_policy.dart';
import 'package:fluxer_app/core/providers/instance/active_instance_provider.dart';
import 'package:fluxer_app/features/settings/presentation/user_settings_nav.dart';
import 'package:fluxer_app/features/ui/ui.dart';

import '../../helpers/test_l10n.dart';
import '../../helpers/well_known_fixture.dart';

void main() {
  testWidgets('OpenPak discovery keeps a single policy in both menus', (
    tester,
  ) async {
    final snapshot = InstanceConfigSnapshot.fromWellKnown(
      wellKnown: wellKnownFixture(
        api: OpenPakPolicy.api,
        gateway: OpenPakPolicy.gateway,
        media: 'https://community.openpak.org/media',
        staticCdn: OpenPakPolicy.origin,
      ),
      normalizer: const InstanceEndpointNormalizer(),
    );
    expect(snapshot.privacyUrl, 'https://openpak.org/privacy');
    expect(snapshot.termsUrl, 'https://openpak.org/terms');
    expect(communityFeedbackUrl, 'https://openpak.org/help');
    expect(
      communityNewsUrl,
      'https://community.openpak.org/channels/1582520607717720065/1582536474367098880',
    );
    late bool showExtra;
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          fluxerBaseUrlProvider.overrideWithValue(snapshot.apiBaseUrl),
        ],
        child: Consumer(
          builder: (_, ref, _) {
            expect(userSettingsShowHelpNav(ref), isTrue);
            expect(userSettingsShowGiveFeedbackNav(ref), isTrue);
            expect(userSettingsShowJoinFluxerLabsNav(ref), isFalse);
            showExtra = userSettingsShowFluxerAppPrivacyNav(ref);
            return const SizedBox.shrink();
          },
        ),
      ),
    );
    expect(showExtra, isFalse);
    final desktop = buildUserSettingsDesktopNav(
      showBilling: false,
      showGiveFeedback: true,
      showHelp: true,
      showJoinFluxerLabs: false,
      isTouchPrimary: false,
      showPrivacyPolicy: snapshot.privacyUrl != null,
      showTerms: snapshot.termsUrl != null,
      showFluxerAppPrivacyPolicy: showExtra,
    );
    expect(desktop.where((e) => e.isPrivacyPolicy), hasLength(1));
    expect(desktop.where((e) => e.isTermsOfService), hasLength(1));
    expect(desktop.any((e) => e.isFluxerAppPrivacyPolicy), isFalse);
    String? opened;
    final mobile = buildUserSettingsMobileNavGroups(
      l10n: testL10n,
      onOpenSection: (_) => fail('unexpected section'),
      onOpenAppLogs: () {},
      showAppLogs: false,
      onOpenWhatsNew: () {},
      onJoinFluxerLabs: () {},
      onGiveFeedback: () {},
      onOpenHelp: () {},
      onLogout: () {},
      showBilling: false,
      showGiveFeedback: true,
      showHelp: true,
      showJoinFluxerLabs: false,
      isTouchPrimary: true,
      onOpenPrivacyPolicy: () => opened = snapshot.privacyUrl,
      onOpenTerms: () => opened = snapshot.termsUrl,
      onOpenFluxerAppPrivacyPolicy: showExtra
          ? () => fail('duplicate privacy')
          : null,
    ).expand((FluxerSettingsNavGroup group) => group.items);
    expect(
      mobile.any(
        (e) => e.label == testL10n.userSettingsNavFluxerAppPrivacyPolicy,
      ),
      isFalse,
    );
    mobile.singleWhere((e) => e.label == testL10n.premiumPrivacyPolicy).onTap();
    expect(opened, 'https://openpak.org/privacy');
  });
}
