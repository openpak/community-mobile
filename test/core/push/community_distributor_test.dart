import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/build/push_provider_kind.dart';
import 'package:fluxer_app/core/push/delivery/display.dart';
import 'package:fluxer_app/core/push/unified_push/distributor_picker_sheet.dart';
import 'package:fluxer_app/core/push/unified_push/unified_push_mobile_device_registration.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/settings/providers/commerce/push_delivery_details_provider.dart';
import 'package:fluxer_app/features/ui/radio_group/fluxer_radio_group.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../helpers/test_l10n.dart';

PushDeliveryDetailsState details(List<String> available, [String? selected]) =>
    PushDeliveryDetailsState(
      pushProvider: PushProviderKind.unifiedPush,
      relayStatus: FluxerRelayDeliveryStatus.notUsed,
      selectedDistributorPackageId: selected,
      availableDistributors: available,
    );

class _Registration extends UnifiedPushMobileDeviceRegistration {
  final attempts = <String>[];
  final first = Completer<bool>();
  @override
  int build() => 0;
  @override
  Future<bool> retryDistributor(String distributor) async {
    attempts.add(distributor);
    if (attempts.length == 1) return first.future;
    return true;
  }
}

void main() {
  test('a removed distributor is not a valid selection', () {
    final state = details(['new'], 'old');
    expect(state.installedDistributor, isNull);
    expect(state.canOpenDistributorSetup, isTrue);
    expect(details(['only']).canOpenDistributorSetup, isTrue);
    expect(details(['only'], 'only').canOpenDistributorSetup, isTrue);
    expect(details(['one', 'two'], 'one').canOpenDistributorSetup, isTrue);
    expect(details([]).canOpenDistributorSetup, isTrue);
  });

  for (final (available, installed) in [
    (<String>[], false),
    (['io.heckel.ntfy'], false),
    (['io.heckel.ntfy'], true),
  ]) {
    testWidgets(
      'open setup with ${available.length} distributors, selected $installed',
      (tester) async {
        final registration = _Registration();
        final colors = buildDarkColorTheme();
        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              unifiedPushMobileDeviceRegistrationProvider.overrideWith(
                () => registration,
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
              home: Scaffold(
                body: Consumer(
                  builder: (context, ref, _) => TextButton(
                    onPressed: () => showUnifiedPushDistributorPickerSheet(
                      context,
                      ref: ref,
                      distributors: available,
                      currentDistributor: installed
                          ? available.single
                          : 'removed',
                    ),
                    child: const Text('Setup'),
                  ),
                ),
              ),
            ),
          ),
        );
        await tester.tap(find.text('Setup'));
        await tester.pumpAndSettle();
        if (available.isEmpty) {
          expect(find.textContaining('install a distributor'), findsOneWidget);
        } else {
          expect(find.text('ntfy'), findsOneWidget);
          expect(
            tester
                .widget<FluxerRadioGroup<String>>(
                  find.byType(FluxerRadioGroup<String>),
                )
                .value,
            installed ? equals(available.single) : isNull,
          );
          final retry = find.text(testL10n.retry);
          if (!installed) {
            expect(retry, findsNothing);
            return;
          }
          expect(retry, findsOneWidget);
          await tester.tap(retry);
          await tester.pump();
          expect(retry, findsNothing);
          expect(registration.attempts, [available.single]);
          registration.first.complete(false);
          await tester.pumpAndSettle();
          expect(find.text(testL10n.genericError), findsOneWidget);
          await tester.tap(retry);
          await tester.pumpAndSettle();
          expect(registration.attempts, [available.single, available.single]);
          expect(find.text('ntfy'), findsNothing);
        }
      },
    );
  }
}
