import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/instance/config_snapshot.dart';
import 'package:fluxer_app/core/instance/openpak_policy.dart';
import 'package:fluxer_app/core/providers/instance/well_known_provider.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/user_security_login.dart';
import 'package:fluxer_app/features/settings/utils/user_settings/search_index.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../../../helpers/input_modality_override.dart';
import '../../../../helpers/test_l10n.dart';

void main() {
  test('security search points to OpenPak and omits local-only controls', () {
    final entries = userSettingsSearchDescriptors().where(
      (e) =>
          e.id.startsWith('security:') ||
          e.id.startsWith('field:account_security:'),
    );
    final fields = <String>[];
    for (final entry in entries) {
      for (final label in [
        entry.label,
        ?entry.description,
        ...entry.keywords,
      ]) {
        fields.add(
          label(testL10n, productName: 'OpenPak Community').toLowerCase(),
        );
      }
    }
    expect(fields, contains('2fa'));
    expect(
      fields,
      contains(testL10n.recoveryKitBackupCodesTitle.toLowerCase()),
    );
    expect(fields.join(' '), isNot(contains('passkey')));
    expect(fields.join(' '), isNot(contains('email')));
    expect(
      entries.map((e) => e.id),
      isNot(contains('security:disable-account')),
    );
  });

  testWidgets('OpenPak owns security even before discovery finishes', (
    tester,
  ) async {
    const channel = MethodChannel('plugins.flutter.io/url_launcher');
    final opened = <String>[];
    final messenger = tester.binding.defaultBinaryMessenger
      ..setMockMethodCallHandler(channel, (call) async {
        opened.add((call.arguments as Map<Object?, Object?>)['url']! as String);
        return true;
      });
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final colors = buildDarkColorTheme();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          inputModalityOverride(touch: true),
          refreshedActiveInstanceProvider.overrideWithValue(
            const InstanceConfigSnapshot(
              apiBaseUrl: OpenPakPolicy.api,
              gatewayUrl: OpenPakPolicy.gateway,
              displayDomain: OpenPakPolicy.host,
            ),
          ),
        ],
        child: MaterialApp(
          locale: kTestLocale,
          localizationsDelegates: fluxerLocalizationsDelegates,
          supportedLocales: FluxerLocalizations.supportedLocales,
          theme: buildFluxerTheme(
            colorTheme: colors,
            textTheme: FluxerTextTheme.fromColors(colors),
            layoutTheme: FluxerLayoutTheme.scaled(),
          ),
          home: const Scaffold(body: UserSecurityLogin()),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byType(OpenPakSecuritySettings), findsOneWidget);
    expect(find.text(testL10n.securityPasskeysSectionTitle), findsNothing);
    expect(opened, isEmpty);
    for (final label in [
      testL10n.securityLoginPasswordSectionTitle,
      testL10n.securityTfaSectionTitle,
      'OpenPak · ${testL10n.dangerZoneDeleteTitle}',
    ]) {
      final row = find.text(label);
      await tester.ensureVisible(row);
      await tester.tap(row);
      await tester.pumpAndSettle();
    }
    expect(opened, [
      'https://openpak.org/account#password',
      'https://openpak.org/account#security',
      'https://openpak.org/account#delete',
    ]);
  });
}
