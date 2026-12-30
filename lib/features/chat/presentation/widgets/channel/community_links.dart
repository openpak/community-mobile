import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/community_ids.dart';
import 'package:fluxer_app/core/permissions/channel_permission_cache_provider.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/channels/utils/navigation/navigate_to_channel_content.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_bottom_sheet.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/external_links/external_url_launcher.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_dart/constants.dart';

class CommunityLinks extends ConsumerWidget {
  const CommunityLinks({required this.channel, super.key});
  final Channel channel;

  static bool _updates(Channel c) =>
      c.id == communityUpdatesId &&
      (c.type == ChannelType.guildText ||
          c.type == ChannelType.guildAnnouncement);

  static bool _forum(Channel c) =>
      (c.id == communityCalendarId || c.id == communityGamesId) &&
      c.type == ChannelType.guildForum;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (channel.guildId != communityGuildId) {
      return const SizedBox.shrink();
    }
    if (!_updates(channel)) {
      if (channel.id == communityUpdatesId) {
        return const SizedBox.shrink();
      }
      final bool event = channel.parentId == communityCalendarId;
      if (channel.type == ChannelType.publicThread &&
          (event || channel.parentId == communityGamesId)) {
        return Wrap(
          alignment: WrapAlignment.center,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            const CommunityUpdatesLink(),
            Padding(
              padding: EdgeInsets.all(context.layout.s2),
              child: Text(
                event
                    ? 'Everyone who can see this event can read your replies.'
                    : 'Everyone who can see this game discussion can read your replies.',
                textAlign: TextAlign.center,
                style: context.textStyles.bodySmall,
              ),
            ),
          ],
        );
      }
      return const CommunityUpdatesLink();
    }
    final String? user = accountUserIdOrNull(ref, watch: true);
    if (user == null) {
      return const SizedBox.shrink();
    }
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _Welcome(key: ValueKey(user), user: user),
        Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            _destination(context, ref, user, communityCalendarId),
            _destination(context, ref, user, communityGamesId),
            Padding(
              padding: EdgeInsets.only(right: context.layout.s4),
              child: TextButton(
                onPressed: () => FluxerBottomSheet.show<void>(
                  context,
                  title: 'OpenPak Community',
                  builder: (_, close) =>
                      const FluxerBottomSheetContent(child: CommunityGuide()),
                ),
                child: const Text('Rules & help'),
              ),
            ),
          ],
        ),
      ],
    );
  }

  static Widget _destination(
    BuildContext context,
    WidgetRef ref,
    String user,
    String id,
  ) {
    final bool updates = id == communityUpdatesId;
    final Channel? target = ref.watch(channelByIdProvider(id)).asData?.value;
    if (target == null ||
        target.guildId != communityGuildId ||
        target.id != id ||
        !(updates ? _updates(target) : _forum(target))) {
      return const SizedBox.shrink();
    }

    final cache = channelPermissionCacheProvider(user);
    final int? bits = ref.watch(cache.select((state) => state[id]));
    if (bits == null) {
      ref.read(cache.notifier).requestChannelBits(id);
    }
    const int requiredBits =
        PermissionBits.viewChannel | PermissionBits.readMessageHistory;
    if (bits == null || (bits & requiredBits) != requiredBits) {
      return const SizedBox.shrink();
    }
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: context.layout.s4,
        vertical: context.layout.s2,
      ),
      child: FluxerButton.secondary(
        label: updates
            ? 'Updates'
            : id == communityGamesId
            ? 'Games'
            : 'Event calendar',
        icon: updates
            ? PhosphorIconsFill.megaphone
            : id == communityGamesId
            ? PhosphorIconsFill.gameController
            : PhosphorIconsFill.calendarBlank,
        onPressedAsync: () async {
          if (accountUserIdOrNull(ref) != user ||
              ref.read(cache)[id] != bits ||
              ref.read(channelByIdProvider(id)).asData?.value != target) {
            return;
          }
          await navigateToChannelContent(
            context: context,
            ref: ref,
            channelId: id,
            guildId: communityGuildId,
            channel: target,
          );
        },
      ),
    );
  }
}

class CommunityUpdatesLink extends ConsumerWidget {
  const CommunityUpdatesLink({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final String? user = accountUserIdOrNull(ref, watch: true);
    if (user == null) {
      return const SizedBox.shrink();
    }
    return CommunityLinks._destination(context, ref, user, communityUpdatesId);
  }
}

class CommunityGuide extends StatefulWidget {
  const CommunityGuide({super.key, this.open = openInBrowserOnly})
    : _forum = false;
  const CommunityGuide.helpForum({super.key, this.open = openInBrowserOnly})
    : _forum = true;

  static bool showInForum(Channel channel, {required bool readable}) =>
      readable &&
      channel.guildId == communityGuildId &&
      channel.id == communityHelpId &&
      channel.type == ChannelType.guildForum;

  final bool _forum;
  final Future<bool> Function(Uri) open;

  @override
  State<CommunityGuide> createState() => _CommunityGuideState();
}

class _CommunityGuideState extends State<CommunityGuide> {
  static const _support = 'https://openpak.org/help';
  static const Map<String, String> _pages = {
    'Console setup': 'https://docs.openpak.org/players/',
    'OpenPak terms': 'https://openpak.org/terms',
    'Service status': 'https://status.openpak.org/',
    'Ask the team for help': _support,
  };
  String? _failed;

  Future<void> _visit(String address) async {
    bool opened;
    try {
      opened = await widget.open(Uri.parse(address));
    } on Exception {
      opened = false;
    }
    if (mounted) {
      setState(() => _failed = opened ? null : address);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget._forum) ...[
          const Text(
            'Posts here are public. Keep personal details and sign-in codes private.',
          ),
          SizedBox(height: context.layout.s2),
          FluxerButton.secondary(
            label: 'Open private support',
            onPressedAsync: () => _visit(_support),
          ),
          if (_failed != null)
            const Text(
              'Could not open the page. Visit $_support in your browser.',
            ),
        ] else ...[
          Text('Before you post', style: context.textStyles.heading),
          SizedBox(height: context.layout.s2),
          const Text(
            'Keep disagreements about the game. No harassment, threats or spam. Keep personal details and sign-in codes private.',
          ),
          SizedBox(height: context.layout.s4),
          const Text(
            'To report a message, press and hold it and choose Report message. For help from staff, open a private help request.',
          ),
          for (final page in _pages.entries) ...[
            SizedBox(height: context.layout.s2),
            FluxerButton.secondary(
              label: page.key,
              onPressedAsync: () => _visit(page.value),
            ),
            if (_failed == page.value)
              Text(
                'Could not open the page. Visit ${page.value} in your browser.',
              ),
          ],
        ],
      ],
    );
  }
}

class _Welcome extends ConsumerStatefulWidget {
  const _Welcome({required this.user, super.key});
  final String user;
  @override
  ConsumerState<_Welcome> createState() => _WelcomeState();
}

class _WelcomeState extends ConsumerState<_Welcome> {
  bool visible = false;
  bool busy = false;
  bool failed = false;

  @override
  void initState() {
    super.initState();
    unawaited(_request('read'));
  }

  Future<void> _request(String action) async {
    if (busy || accountUserIdOrNull(ref) != widget.user) {
      return;
    }
    setState(() => busy = true);
    bool? pending;
    try {
      final reply = await ref
          .read(fluxerDioProvider)
          .post<Map<String, dynamic>>(
            '/users/@me/openpak/welcome',
            data: {'action': action},
          );
      final value = reply.data?['welcome'];
      if (value is bool) {
        pending = value;
      }
    } on Exception {
      // The guide remains available even when account preferences are offline.
    }
    if (!mounted || accountUserIdOrNull(ref) != widget.user) {
      return;
    }
    setState(() {
      busy = false;
      failed = action == 'dismiss' && (pending ?? true);
      visible = failed || (pending ?? false);
    });
  }

  @override
  Widget build(BuildContext context) {
    if (!visible) {
      return const SizedBox.shrink();
    }
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: context.layout.s3),
      child: Wrap(
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          const Text(
            'Welcome to OpenPak! I’m Pakka. Open Rules & help below for console setup and support.',
          ),
          TextButton(
            onPressed: busy ? null : () => _request('dismiss'),
            child: const Text('Got it'),
          ),
          if (failed) const Text('Couldn’t save. Try again.'),
        ],
      ),
    );
  }
}
