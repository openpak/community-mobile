import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/lobby_dashboard.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  final snapshot = {
    'online': 12,
    'responding': 2,
    'total': 3,
    'checked': '2026-12-29T18:00:00Z',
    'rooms': [
      {
        'title': 'Race',
        'capacity': 4,
        'players': 2,
        'private': true,
        'friends': ['Sam'],
      },
      {
        'title': 'Kart',
        'capacity': 2,
        'players': 2,
        'private': false,
        'friends': <String>[],
      },
    ],
  };
  test('missing online stays unknown, invalid session rejected', () {
    expect(parseSessions({...snapshot, 'online': null}).online, isNull);
    expect(
      () => parseSessions({
        ...snapshot,
        'rooms': [
          {'capacity': 1, 'players': 3},
        ],
      }),
      throwsFormatException,
    );
  });
  testWidgets(
    'dashboard separates occupancy from privacy and expands friends',
    (t) async {
      await t.binding.setSurfaceSize(const Size(320, 990));
      addTearDown(() => t.binding.setSurfaceSize(null));
      await t.pumpWidget(
        MaterialApp(
          localizationsDelegates: FluxerLocalizations.localizationsDelegates,
          home: Scaffold(body: SessionBoard(data: parseSessions(snapshot))),
        ),
      );
      expect(find.text('12'), findsOneWidget);
      expect(find.text('Private · 2 of 4 players'), findsOneWidget);
      expect(find.text('2 open seats'), findsOneWidget);
      expect(find.text('Full'), findsOneWidget);
      expect(find.text('Public · 2 of 2 players'), findsOneWidget);
      expect(find.text('@Sam'), findsNothing);
      await t.tap(find.text('Race'));
      await t.pumpAndSettle();
      expect(find.text('@Sam'), findsOneWidget);
      await t.tap(find.text('With friends'));
      await t.pumpAndSettle();
      expect(find.text('Kart'), findsNothing);
      await t.tap(find.text('With friends'));
      await t.tap(find.text('Open seats only'));
      await t.pumpAndSettle();
      expect(find.text('Kart'), findsNothing);
      await t.enterText(find.byType(TextField), 'kart');
      await t.pump();
      expect(find.text('No matching sessions'), findsOneWidget);
      expect(t.takeException(), isNull);
    },
  );

  testWidgets('a refresh removes former friends and updates available seats', (
    t,
  ) async {
    await t.binding.setSurfaceSize(const Size(320, 990));
    addTearDown(() => t.binding.setSurfaceSize(null));
    Future<void> refresh(int players, List<String> friends) async {
      final data = parseSessions({
        ...snapshot,
        'rooms': [
          {
            'title': 'Race',
            'capacity': 4,
            'players': players,
            'private': true,
            'friends': friends,
          },
        ],
      });
      await t.pumpWidget(
        MaterialApp(
          localizationsDelegates: FluxerLocalizations.localizationsDelegates,
          home: Scaffold(body: SessionBoard(data: data)),
        ),
      );
      await t.pumpAndSettle();
    }

    await refresh(3, ['Sam']);
    expect(find.text('1 open seat'), findsOneWidget);
    await t.tap(find.text('Race'));
    await t.pumpAndSettle();
    expect(find.text('@Sam'), findsOneWidget);
    await refresh(4, []);
    expect(find.text('@Sam'), findsNothing);
    expect(find.byType(ExpansionTile), findsNothing);
    expect(find.text('Private · 4 of 4 players'), findsOneWidget);
    expect(find.text('Full'), findsOneWidget);
    await t.tap(find.text('Open seats only'));
    await t.pumpAndSettle();
    expect(find.text('No matching sessions'), findsOneWidget);
    await refresh(2, ['Lee']);
    expect(find.text('2 open seats'), findsOneWidget);
    expect(find.text('@Lee'), findsNothing);
    await t.tap(find.text('Race'));
    await t.pumpAndSettle();
    expect(find.text('@Lee'), findsOneWidget);
    expect(find.text('@Sam'), findsNothing);
    expect(t.takeException(), isNull);
  });

  testWidgets(
    'hide friend details while away and refresh with the same filters',
    (t) async {
      await t.binding.setSurfaceSize(const Size(380, 990));
      addTearDown(() => t.binding.setSurfaceSize(null));
      final dio = Dio();
      addTearDown(dio.close);
      final pending = <(RequestOptions, RequestInterceptorHandler)>[];
      dio.interceptors.add(
        InterceptorsWrapper(
          onRequest: (options, handler) {
            pending.add((options, handler));
          },
        ),
      );
      void reply(int index) {
        final (options, handler) = pending[index];
        handler.resolve(
          Response<Object?>(
            requestOptions: options,
            statusCode: 200,
            data: snapshot,
          ),
        );
      }

      Future<void> cycle(AppLifecycleState state) async {
        t.binding.handleAppLifecycleStateChanged(state);
        await t.pump();
        await t.pump(const Duration(milliseconds: 20));
      }

      await cycle(AppLifecycleState.resumed);
      await t.pumpWidget(
        ProviderScope(
          overrides: [
            currentUserIdProvider.overrideWithValue('me'),
            fluxerDioProvider.overrideWithValue(dio),
          ],
          child: const MaterialApp(
            localizationsDelegates: FluxerLocalizations.localizationsDelegates,
            home: Scaffold(body: LobbyDashboard(user: 'me')),
          ),
        ),
      );
      await t.pump(const Duration(milliseconds: 20));
      expect(pending, hasLength(1));
      reply(0);
      await t.pumpAndSettle();
      await t.tap(find.text('Public only'));
      await t.pumpAndSettle();
      expect(find.text('Race'), findsNothing);
      expect(find.text('Kart'), findsOneWidget);
      await t.tap(find.text('Clear filters'));
      await t.pumpAndSettle();
      await t.enterText(find.byType(TextField), 'race');
      await t.tap(find.text('With friends'));
      await t.pumpAndSettle();
      await t.tap(find.text('Race'));
      await t.pumpAndSettle();
      expect(find.text('@Sam'), findsOneWidget);
      await t.pump(const Duration(seconds: 16));
      expect(pending, hasLength(2));
      await cycle(AppLifecycleState.inactive);
      expect(find.text('@Sam'), findsNothing);
      expect(pending[1].$1.cancelToken!.isCancelled, isTrue);
      await cycle(AppLifecycleState.paused);
      await t.pump(const Duration(minutes: 1));
      expect(pending, hasLength(2));
      await cycle(AppLifecycleState.resumed);
      expect(pending, hasLength(3));
      reply(1);
      await t.pump(const Duration(milliseconds: 20));
      expect(find.text('Race'), findsNothing);
      pending[2].$2.reject(DioException(requestOptions: pending[2].$1));
      await t.pumpAndSettle();
      expect(find.textContaining('Sessions unavailable'), findsOneWidget);
      await t.pump(const Duration(seconds: 16));
      expect(pending, hasLength(4));
      reply(3);
      await t.pumpAndSettle();
      expect(find.text('race'), findsOneWidget);
      expect(
        t
            .widget<FilterChip>(find.widgetWithText(FilterChip, 'With friends'))
            .selected,
        isTrue,
      );
      expect(find.text('Race'), findsOneWidget);
      expect(find.text('Kart'), findsNothing);
      await t.pumpWidget(const SizedBox());
    },
  );
}
