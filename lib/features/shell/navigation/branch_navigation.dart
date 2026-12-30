import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/router/community_home.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/router/shell_location_resolver.dart';
import 'package:fluxer_app/features/notifications/presentation/inbox_sheet.dart';
import 'package:fluxer_app/features/profile/presentation/sheets/current_user_profile_sheet.dart';
import 'package:fluxer_app/features/shell/navigation/chat_back.dart';
import 'package:fluxer_app/features/shell/utils/popup_navigation.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:go_router/go_router.dart';

void handleMobileShellBranchSelection({
  required BuildContext context,
  required WidgetRef ref,
  required StatefulNavigationShell navigationShell,
  required int index,
}) {
  popTopShellPopupRoute();
  if (index == shellHomeBranchIndex) {
    unawaited(_openCommunityHome(context, ref));
    return;
  }
  if (shellShowsConcurrentChannelList(context)) {
    if (index == shellNotificationsBranchIndex) {
      unawaited(NotificationsInboxSheet.show(context));
      return;
    }
    if (index == shellYouBranchIndex) {
      unawaited(CurrentUserProfileSheet.show(context, ref));
      return;
    }
  }
  navigationShell.goBranch(
    index,
    initialLocation: index == navigationShell.currentIndex,
  );
}

Future<void> _openCommunityHome(BuildContext context, WidgetRef ref) async {
  final router = GoRouter.of(context);
  final before = router.state.uri;
  final user = ref.read(currentUserIdProvider);
  final target = await communityHome(ref.read(fluxerDatabaseProvider), user);
  if (context.mounted &&
      router.state.uri == before &&
      ref.read(currentUserIdProvider) == user) {
    router.go(target);
  }
}
