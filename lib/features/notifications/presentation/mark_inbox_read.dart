import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/notifications/data/notifications_repository.dart';
import 'package:fluxer_app/features/notifications/domain/unread_inbox_entry.dart';
import 'package:fluxer_app/features/notifications/providers/notifications_providers.dart';
import 'package:fluxer_app/features/settings/providers/preferences/advanced_preferences_provider.dart';
import 'package:fluxer_app/features/ui/settings/fluxer_settings_confirm_sheet.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';

Future<void> confirmAndMarkInboxRead(
  BuildContext context,
  ProviderContainer container,
  String userId,
) async {
  bool active() =>
      context.mounted &&
      container.read(authStateProvider) &&
      container.read(currentUserIdProvider) == userId;
  if (!active()) {
    return;
  }
  final bool skipConfirmation = container.read(
    advancedPreferencesProvider.select(
      (state) => state.skipMarkAllAsReadConfirmation,
    ),
  );
  if (!skipConfirmation) {
    final bool? confirmed = await showFluxerSettingsConfirmSheet(
      context,
      title: FluxerLocalizations.of(context).notificationsMarkAsRead,
      description: FluxerLocalizations.of(
        context,
      ).advancedSettingSkipMarkAllAsReadDescription,
      confirmLabel: FluxerLocalizations.of(context).notificationsMarkAsRead,
    );
    if (confirmed != true || !active()) {
      return;
    }
  }

  final subscription = container.listen(
    unreadInboxChannelListProvider.future,
    (_, _) {},
  );
  final List<UnreadInboxEntry> entries;
  try {
    entries = await subscription.read();
  } finally {
    subscription.close();
  }
  if (entries.isEmpty || !active()) {
    return;
  }
  final NotificationsRepository repo = container.read(
    notificationsRepositoryProvider,
  );
  await repo.markAllInboxChannelsAsRead(entries);
  if (active()) {
    container.invalidate(unreadInboxChannelListProvider);
  }
}
