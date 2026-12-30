import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/community_ids.dart';
import 'package:fluxer_app/core/permissions/channel_permission_cache_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/community_links.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_bottom_sheet.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_dart/constants.dart';

import '../../helpers/test_l10n.dart';

const _calendar = Channel(
  id: communityCalendarId,
  guildId: communityGuildId,
  name: 'calendar',
  type: ChannelType.guildForum,
);
const _games = Channel(
  id: communityGamesId,
  guildId: communityGuildId,
  name: 'games',
  type: ChannelType.guildForum,
);
const _updates = Channel(
  id: communityUpdatesId,
  guildId: communityGuildId,
  name: 'updates',
);
const int _read =
    PermissionBits.viewChannel | PermissionBits.readMessageHistory;

class _Permissions extends ChannelPermissionCache {
  _Permissions(this.bits);
  final int? bits;
  @override
  ChannelPermissionCaches build(String accountUserId) =>
      ChannelPermissionCaches(
        effective: {
          if (bits != null) ...{
            communityCalendarId: bits!,
            communityGamesId: bits!,
            communityUpdatesId: bits!,
          },
        },
      );
  @override
  void requestChannelBits(String channelId) {}
  void revoke() => state = const ChannelPermissionCaches(
    effective: {communityCalendarId: 0},
  );
}

Future<_Permissions> _show(
  WidgetTester tester,
  Channel source, {
  Channel? target = _calendar,
  Channel? games = _games,
  int? bits = _read,
  Widget? content,
  bool directMessage = false,
  Dio? client,
}) async {
  final theme = buildDarkColorTheme();
  final permissions = _Permissions(bits);
  await tester.pumpWidget(
    ProviderScope(
      key: UniqueKey(),
      overrides: [
        fluxerDioProvider.overrideWithValue(
          client ??
              (Dio()
                ..interceptors.add(
                  InterceptorsWrapper(
                    onRequest: (options, handler) => handler.resolve(
                      Response<Map<String, dynamic>>(
                        requestOptions: options,
                        data: {'welcome': false},
                      ),
                    ),
                  ),
                )),
        ),
        currentUserIdProvider.overrideWithValue('123'),
        channelPermissionCacheProvider('123').overrideWith(() => permissions),
        channelByIdProvider(
          communityGamesId,
        ).overrideWith((ref) => Stream<Channel?>.value(games)),
        channelByIdProvider(
          source.id == communityUpdatesId
              ? communityCalendarId
              : communityUpdatesId,
        ).overrideWith((ref) => Stream<Channel?>.value(target)),
      ],
      child: MaterialApp(
        locale: kTestLocale,
        localizationsDelegates: fluxerLocalizationsDelegates,
        supportedLocales: FluxerLocalizations.supportedLocales,
        theme: buildFluxerTheme(
          colorTheme: theme,
          textTheme: FluxerTextTheme.fromColors(theme),
          layoutTheme: FluxerLayoutTheme.scaled(),
        ),
        home: Scaffold(
          body: SizedBox(
            width: 320,
            child: directMessage
                ? const CommunityUpdatesLink()
                : content == null
                ? CommunityLinks(channel: source)
                : FluxerBottomSheetContent(child: content),
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return permissions;
}

void main() {
  testWidgets(
    'Pakka welcome retries dismissal and leaves the guide available',
    (tester) async {
      final actions = <String>[];
      final dio = Dio()
        ..interceptors.add(
          InterceptorsWrapper(
            onRequest: (options, handler) {
              expect(options.path, '/users/@me/openpak/welcome');
              actions.add((options.data as Map)['action'] as String);
              if (actions.length == 2) {
                handler.reject(DioException(requestOptions: options));
                return;
              }
              handler.resolve(
                Response<Map<String, dynamic>>(
                  requestOptions: options,
                  data: {'welcome': actions.length == 1},
                ),
              );
            },
          ),
        );
      await _show(tester, _updates, client: dio);
      await tester.pumpAndSettle();
      expect(find.textContaining('I’m Pakka'), findsOneWidget);
      await tester.tap(find.text('Got it'));
      await tester.pumpAndSettle();
      expect(find.textContaining('Try again.'), findsOneWidget);
      await tester.tap(find.text('Got it'));
      await tester.pumpAndSettle();
      expect(find.text('Got it'), findsNothing);
      expect(find.text('Rules & help'), findsOneWidget);
      expect(actions, ['read', 'dismiss', 'dismiss']);
    },
  );

  testWidgets('DM shortcut follows Updates access and revocation', (
    tester,
  ) async {
    final permissions = await _show(
      tester,
      _calendar,
      target: _updates,
      directMessage: true,
    );
    expect(find.text('Updates'), findsOneWidget);
    expect(find.text('Rules & help'), findsNothing);
    permissions.revoke();
    await tester.pumpAndSettle();
    expect(find.text('Updates'), findsNothing);
    for (final target in [
      null,
      _calendar,
      _updates.copyWith(guildId: 'other'),
      _updates.copyWith(type: ChannelType.guildForum),
    ]) {
      await _show(tester, _calendar, target: target, directMessage: true);
      expect(find.text('Updates'), findsNothing);
    }
  });

  testWidgets('channels and threads return to the official feed only', (
    tester,
  ) async {
    for (final type in [
      ChannelType.guildText,
      ChannelType.privateThread,
      ChannelType.publicThread,
      ChannelType.guildVoice,
    ]) {
      final source = _updates.copyWith(id: '42', type: type);
      await _show(tester, source, target: _updates);
      expect(find.text('Updates'), findsOneWidget);
      await _show(
        tester,
        source,
        target: _updates,
        bits: PermissionBits.viewChannel,
      );
      expect(find.text('Updates'), findsNothing);
      await _show(tester, source.copyWith(guildId: 'other'), target: _updates);
      expect(find.text('Updates'), findsNothing);
    }
  });

  testWidgets(
    'Only official readable Help offers private support without forwarding a post',
    (tester) async {
      final help = _calendar.copyWith(id: communityHelpId, name: 'help');
      expect(CommunityGuide.showInForum(help, readable: true), isTrue);
      expect(CommunityGuide.showInForum(help, readable: false), isFalse);
      for (final other in [
        help.copyWith(guildId: 'other'),
        help.copyWith(id: 'other'),
        help.copyWith(type: ChannelType.guildText),
      ]) {
        expect(CommunityGuide.showInForum(other, readable: true), isFalse);
      }
      final urls = <Uri>[];
      await _show(
        tester,
        help,
        content: CommunityGuide.helpForum(
          open: (uri) async {
            urls.add(uri);
            return urls.length > 1;
          },
        ),
      );
      expect(find.textContaining('Posts here are public'), findsOneWidget);
      expect(find.text('Console setup'), findsNothing);
      for (final failure in [true, false]) {
        await tester.tap(find.text('Open private support'));
        await tester.pumpAndSettle();
        expect(
          find.textContaining('Could not open'),
          failure ? findsOneWidget : findsNothing,
        );
      }
      expect(
        urls.map((u) => u.toString()),
        List.filled(2, 'https://openpak.org/help'),
      );
    },
  );

  testWidgets(
    'public pages use fixed addresses and recover from launcher failure',
    (tester) async {
      final visited = <Uri>[];
      await _show(
        tester,
        _updates,
        content: CommunityGuide(
          open: (uri) async {
            visited.add(uri);
            if (visited.length == 1) {
              return false;
            }
            if (visited.length == 2) {
              throw Exception('No browser');
            }
            return true;
          },
        ),
      );
      for (final label in [
        'Console setup',
        'OpenPak terms',
        'Service status',
        'Ask the team for help',
      ]) {
        await tester.ensureVisible(find.text(label));
        await tester.pumpAndSettle();
        await tester.tap(find.text(label));
        await tester.pumpAndSettle();
        expect(
          find.textContaining('Could not open'),
          visited.length < 3 ? findsOneWidget : findsNothing,
        );
      }
      expect(visited.map((uri) => uri.toString()), [
        'https://docs.openpak.org/players/',
        'https://openpak.org/terms',
        'https://status.openpak.org/',
        'https://openpak.org/help',
      ]);
    },
  );

  testWidgets('guide remains available without calendar access', (
    tester,
  ) async {
    await _show(tester, _updates, bits: 0);
    expect(find.text('Event calendar'), findsNothing);
    await tester.tap(find.text('Rules & help'));
    await tester.pumpAndSettle();
    expect(find.text('Before you post'), findsOneWidget);
    expect(find.text('Ask the team for help'), findsOneWidget);
  });
  testWidgets('guide is limited to the official Updates feed', (tester) async {
    for (final channel in [
      _calendar,
      _updates.copyWith(guildId: 'other'),
      _updates.copyWith(id: 'other'),
      _updates.copyWith(type: ChannelType.guildForum),
    ]) {
      await _show(tester, channel);
      expect(find.text('Rules & help'), findsNothing);
    }
  });
  testWidgets('only shows links for the official readable destinations', (
    tester,
  ) async {
    final permissions = await _show(tester, _updates);
    expect(find.text('Event calendar'), findsOneWidget);
    expect(find.text('Games'), findsOneWidget);
    permissions.revoke();
    await tester.pumpAndSettle();
    expect(find.text('Event calendar'), findsNothing);
    expect(find.text('Games'), findsNothing);
    await _show(tester, _games, target: _updates);
    expect(find.text('Updates'), findsOneWidget);
    await _show(tester, _calendar, target: _updates);
    expect(find.text('Updates'), findsOneWidget);
  });
  testWidgets('missing data, wrong guild, type and permissions fail closed', (
    tester,
  ) async {
    for (final bits in [
      null,
      0,
      PermissionBits.viewChannel,
      PermissionBits.readMessageHistory,
    ]) {
      await _show(tester, _updates, bits: bits);
      expect(find.text('Games'), findsNothing);
      expect(find.text('Event calendar'), findsNothing);
    }
    for (final games in [
      null,
      _calendar,
      _games.copyWith(guildId: 'other'),
      _games.copyWith(type: ChannelType.guildText),
    ]) {
      await _show(tester, _updates, games: games);
      expect(find.text('Games'), findsNothing);
      expect(find.text('Event calendar'), findsOneWidget);
    }
    for (final target in [
      null,
      _calendar.copyWith(guildId: 'other'),
      _calendar.copyWith(type: ChannelType.guildText),
    ]) {
      await _show(tester, _updates, target: target);
      expect(find.text('Event calendar'), findsNothing);
    }
  });
  testWidgets(
    'event reply notice stays out of private and unrelated channels',
    (tester) async {
      const event = Channel(
        id: '41',
        guildId: communityGuildId,
        name: 'Cup',
        parentId: communityCalendarId,
        type: ChannelType.publicThread,
      );
      await _show(tester, event.copyWith(parentId: communityGamesId));
      expect(find.textContaining('game discussion'), findsOneWidget);
      await _show(tester, event, target: _updates);
      expect(find.text('Updates'), findsOneWidget);
      expect(find.textContaining('read your replies'), findsOneWidget);
      await _show(tester, event, target: _updates, bits: 0);
      expect(find.text('Updates'), findsNothing);
      expect(find.textContaining('read your replies'), findsOneWidget);
      for (final other in [
        event.copyWith(type: ChannelType.dm),
        event.copyWith(parentId: '44'),
        event.copyWith(guildId: '45'),
      ]) {
        await _show(tester, other);
        expect(find.textContaining('read your replies'), findsNothing);
      }
    },
  );
}
