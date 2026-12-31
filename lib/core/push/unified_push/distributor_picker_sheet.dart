import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/push/delivery/display.dart';
import 'package:fluxer_app/core/push/services/unified_push_service.dart';
import 'package:fluxer_app/core/push/unified_push/unified_push_functions.dart';
import 'package:fluxer_app/core/push/unified_push/unified_push_mobile_device_registration.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/settings/providers/commerce/push_delivery_details_provider.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_bottom_sheet.dart';
import 'package:fluxer_app/features/ui/radio_group/fluxer_radio_group.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:unifiedpush_ui/unifiedpush_ui.dart';

Future<void> showUnifiedPushDistributorPickerSheet(
  BuildContext context, {
  required WidgetRef ref,
  required List<String> distributors,
  required String? currentDistributor,
}) async {
  if (!context.mounted) {
    return;
  }
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  final FluxerUnifiedPushFunctions functions = FluxerUnifiedPushFunctions();
  if (distributors.isEmpty) {
    await UnifiedPushUi(
      context: context,
      instances: const <String>[],
      unifiedPushFunctions: functions,
      showNoDistribDialog: true,
      onNoDistribDialogDismissed: () {},
    ).onNoDistributorFound();
    return;
  }
  final selected = distributors.contains(currentDistributor)
      ? currentDistributor
      : null;

  var busy = false;
  var failed = false;
  await FluxerBottomSheet.show<void>(
    context,
    useRootNavigator: true,
    title: l10n.notificationsPushDeliveryDistributorSheetTitle,
    builder: (sheetContext, close) {
      return StatefulBuilder(
        builder: (sheet, update) {
          Future<void> connect(String value) async {
            if (busy || !context.mounted) return;
            update(() {
              busy = true;
              failed = false;
            });
            try {
              if (value == selected) {
                final refreshed = await ref
                    .read(unifiedPushMobileDeviceRegistrationProvider.notifier)
                    .retryDistributor(value);
                if (!refreshed) throw StateError('Distributor unavailable');
              } else {
                await functions.saveDistributor(value);
                for (final instance
                    in UnifiedPushService.instance.distributorInstances) {
                  await functions.registerApp(instance);
                }
              }
              if (context.mounted) ref.invalidate(pushDeliveryDetailsProvider);
              if (sheet.mounted) close();
            } on Object {
              if (sheet.mounted) {
                update(() {
                  busy = false;
                  failed = true;
                });
              }
            }
          }

          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              FluxerRadioGroup<String>(
                value: selected,
                onChanged: (value) {
                  if (value != selected) connect(value);
                },
                items: distributors
                    .map(
                      (String id) => FluxerRadioItem<String>(
                        value: id,
                        enabled: !busy,
                        label: formatUnifiedPushDistributor(id),
                        leading: PhosphorIcon(
                          PhosphorIconsFill.plugs,
                          size: 20,
                          color: sheetContext.colors.textSecondary,
                        ),
                      ),
                    )
                    .toList(),
              ),
              if (failed)
                Semantics(liveRegion: true, child: Text(l10n.genericError)),
              if (busy)
                const LinearProgressIndicator()
              else if (selected != null)
                TextButton(
                  onPressed: () => connect(selected),
                  child: Text(l10n.retry),
                ),
            ],
          );
        },
      );
    },
  );
}
