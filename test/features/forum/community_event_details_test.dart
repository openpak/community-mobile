import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/forum/presentation/community_boards.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('Subscribe copies the whole schedule with optional reminders', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(360, 640));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final messenger = tester.binding.defaultBinaryMessenger;
    final copied = <String>[];
    messenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
      if (call.method == 'Clipboard.setData') {
        copied.add(
          (call.arguments as Map<Object?, Object?>)['text']! as String,
        );
      }
      return null;
    });
    addTearDown(
      () => messenger.setMockMethodCallHandler(SystemChannels.platform, null),
    );
    await tester.pumpWidget(
      const MaterialApp(
        localizationsDelegates: FluxerLocalizations.localizationsDelegates,
        home: Scaffold(body: CommunityCalendar(events: [], loading: false)),
      ),
    );
    expect(find.text('Cup results'), findsOneWidget);
    await tester.tap(find.text('Subscribe'));
    await tester.pumpAndSettle();
    for (final suffix in ['', '?reminder=15']) {
      if (suffix.isNotEmpty) {
        await tester.tap(find.text('15-minute reminders'));
        await tester.pumpAndSettle();
        expect(find.text('Link copied'), findsNothing);
      }
      await tester.tap(find.text('Copy link'));
      await tester.pumpAndSettle();
      expect(copied.last, 'https://openpak.org/calendar.ics$suffix');
      expect(find.text('Link copied'), findsOneWidget);
    }
    await tester.tap(find.text('Close'));
    await tester.pumpAndSettle();
    expect(find.text('Today'), findsOneWidget);
    const game = 'Race + Rally · Wii U';
    final start = DateTime.now();
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: FluxerLocalizations.localizationsDelegates,
        home: Scaffold(
          body: CommunityCalendar(
            loading: false,
            events: [
              (
                game: game,
                id: '1',
                title: 'Tournament',
                start: start,
                end: start.add(const Duration(hours: 1)),
                detail: '',
              ),
            ],
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('All games'));
    await tester.pumpAndSettle();
    await tester.tap(find.text(game).last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Subscribe'));
    await tester.pumpAndSettle();
    expect(find.text('Subscribe to $game'), findsOneWidget);
    await tester.tap(find.text('15-minute reminders'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Copy link'));
    await tester.pumpAndSettle();
    expect(Uri.parse(copied.last).queryParameters, {
      'game': game,
      'reminder': '15',
    });
    expect(tester.takeException(), isNull);
  });
  test('cup numbers are edition-specific and rotations match their time', () {
    const wii = 'Mario Kart 8 · Wii U';
    const nx = 'Mario Kart 8 Deluxe · Switch';
    CalendarDestination? target(
      String game,
      String id, [
      String detail = 'Tournament code 012345678901\nTeam scores',
    ]) => calendarDestination((
      game: game,
      id: id,
      title: 'Test',
      start: DateTime.fromMillisecondsSinceEpoch(100000),
      end: DateTime.fromMillisecondsSinceEpoch(200000),
      detail: detail,
    ));
    expect(
      target(wii, '$wii/42')?.url.toString(),
      'https://kart.openpak.org/tournaments/42',
    );
    expect(
      target(nx, '$nx/42')?.url.toString(),
      'https://kart.openpak.org/mk8d/tournaments/42',
    );
    expect(
      target(nx, '$nx/42')?.composer.toString(),
      'https://verse.openpak.org/new?community=11174369897908572408&event=mk8d-42',
    );
    expect(
      target(wii, '$wii/42')?.composer.toString(),
      'https://verse.openpak.org/new?community=15978639002408142580&event=mk8-42',
    );
    expect(
      target('Splatoon 3', 's3/100')?.composer.toString(),
      'https://verse.openpak.org/new?community=16400792646994346638&event=s3-100',
    );
    expect(target(nx, '$nx/42')?.code, '012345678901');
    expect(target(nx, '$nx/42', 'Tournament code 1234567890123')?.code, isNull);
    expect(target(nx, '$wii/42'), isNull);
    expect(target(nx, '$nx/42?redirect=x'), isNull);
    expect(
      target('Splatoon 3', 's3/100')?.url.toString(),
      'https://splat.openpak.org/splatoon3',
    );
    expect(target('Splatoon 3', 's3/101'), isNull);
    expect(target('Splatoon 3', 'special/100'), isNull);
  });
  for (final tag in 'en de es fr it ja ko nl pl pt ru'.split(' ')) {
    testWidgets('only a current cup offers a code and a preview in $tag', (
      tester,
    ) async {
      final strings = lookupFluxerLocalizations(Locale(tag));
      final messenger = tester.binding.defaultBinaryMessenger;
      final copied = <String>[];
      messenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
        if (call.method == 'Clipboard.setData') {
          copied.add(
            (call.arguments as Map<Object?, Object?>)['text']! as String,
          );
        }
        return null;
      });
      addTearDown(
        () => messenger.setMockMethodCallHandler(SystemChannels.platform, null),
      );
      final now = DateTime.now();
      const game = 'Mario Kart 8 Deluxe · Switch';
      Future<void> render(bool stale, DateTime end) async {
        await tester.pumpWidget(
          MaterialApp(
            locale: Locale(tag),
            supportedLocales: FluxerLocalizations.supportedLocales,
            localizationsDelegates: FluxerLocalizations.localizationsDelegates,
            home: Scaffold(
              body: CommunityCalendar(
                loading: false,
                events: [
                  (
                    game: game,
                    id: '$game/42',
                    title: 'Cup',
                    start: now.subtract(const Duration(hours: 1)),
                    end: end,
                    detail: 'Tournament code 012345678901\n',
                  ),
                ],
                stale: stale,
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
      }

      final end = now.add(const Duration(hours: 1));
      await render(false, end);
      await tester.tap(find.text(strings.openPakToday));
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(
        find.text(strings.openPakEventDetails),
        150,
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text(strings.openPakEventDetails));
      await tester.pumpAndSettle();
      expect(find.textContaining(strings.openPakLiveNow), findsWidgets);
      final button = find.text(strings.openPakCopyCode('Switch'));
      expect(find.text(strings.openPakViewCup('Switch')), findsOneWidget);
      final share = find.text(strings.openPakShareToOpenVerse);
      await tester.ensureVisible(share);
      await tester.pumpAndSettle();
      await tester.tap(share);
      await tester.pumpAndSettle();
      expect(find.text(strings.openPakShareReview(game)), findsOneWidget);
      expect(find.text(strings.openPakOpenComposer), findsOneWidget);
      await tester.tap(find.text(strings.openPakCancel));
      await tester.pumpAndSettle();
      expect(copied, isEmpty);
      await tester.ensureVisible(button);
      await tester.pumpAndSettle();
      await tester.tap(button);
      await tester.pumpAndSettle();
      expect(copied, ['012345678901']);
      expect(find.text(strings.openPakCodeCopied('Switch')), findsOneWidget);
      await render(true, end);
      expect(button, findsNothing);
      expect(share, findsNothing);
      await render(false, now);
      expect(button, findsNothing);
      expect(share, findsNothing);
    });
  }
  const channel = MethodChannel('org.openpak.community/calendar');
  testWidgets('same-name Challenge windows open and save independently', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(360, 640));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final calls = <MethodCall>[];
    final messenger = tester.binding.defaultBinaryMessenger
      ..setMockMethodCallHandler(channel, (call) async {
        calls.add(call);
        return true;
      });
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
    final now = DateTime.now();
    DateTime slot(int hour) => DateTime(now.year, now.month + 1, 16, hour);
    const title = 'Challenge · Monthly Challenge: High Jump!';
    const detail = 'Tower Control · Brinewater Springs / MakoMart';
    final rows = [
      for (final hour in [2, 18, 10])
        {
          'id': 'special/$hour',
          'title': title,
          'game': 'Splatoon 3',
          'detail': detail,
          'start': slot(hour).toUtc().toIso8601String(),
          'end': slot(hour + 2).toUtc().toIso8601String(),
        },
    ];
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: FluxerLocalizations.localizationsDelegates,
        home: Scaffold(
          body: CommunityCalendar(
            events: rows.map((row) => parseEvent(row)!).toList(),
            loading: false,
          ),
        ),
      ),
    );
    await tester.tap(find.byTooltip('Next month'));
    await tester.pumpAndSettle();
    final dot = find.byKey(const ValueKey('event-dot-16'));
    expect(dot, findsOneWidget);
    await tester.tap(find.text('16'));
    await tester.pumpAndSettle();
    for (final hour in [2, 10, 18]) {
      final time = find.text(
        '${hour.toString().padLeft(2, '0')}:00 – ${(hour + 2).toString().padLeft(2, '0')}:00',
      );
      await tester.scrollUntilVisible(time, 90);
      await tester.pumpAndSettle();
      await tester.tap(time);
      await tester.pumpAndSettle();
      expect(find.text(title), findsOneWidget);
      expect(find.text(detail), findsOneWidget);
      final save = find.text('Add to calendar');
      await tester.ensureVisible(save);
      await tester.pumpAndSettle();
      await tester.tap(save);
      await tester.pumpAndSettle();
      expect(calls.last.arguments, {
        'title': title,
        'game': 'Splatoon 3',
        'start': slot(hour).millisecondsSinceEpoch,
        'end': slot(hour + 2).millisecondsSinceEpoch,
      });
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(find.text('Back to month'), findsOneWidget);
    }
    expect(calls, hasLength(3));
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(dot, findsOneWidget);
  });
  final games = gameCards([
    for (final console in ['Wii U', 'Switch'])
      {
        'id': console == 'Switch' ? 1 : 2,
        'console': console,
        'name': 'Race',
        'status': 'live',
      },
  ], null);

  test('covers respect the platform and reject ambiguous titles', () {
    expect(calendarGame('Race', games), isNull);
    expect(calendarGame('Race · Switch', games)?.id, 1);
    expect(calendarGame('Race · Wii U', games)?.id, 2);
    expect(calendarGame('Race · DS', games), isNull);
    expect(calendarGame('Race', games.take(1).toList()), isNotNull);
  });

  testWidgets(
    'calendar draft follows refreshed schedule and Back restores agenda',
    (tester) async {
      await tester.binding.setSurfaceSize(const Size(360, 740));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      final now = DateTime.now();
      final calls = <MethodCall>[];
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, (
        call,
      ) async {
        calls.add(call);
        return false;
      });
      addTearDown(
        () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
          channel,
          null,
        ),
      );
      final start = now.subtract(const Duration(minutes: 30));
      final end = now.add(const Duration(hours: 2));
      Future<void> render(DateTime finish, {bool stale = false}) async {
        await tester.pumpWidget(
          MaterialApp(
            localizationsDelegates: FluxerLocalizations.localizationsDelegates,
            home: Scaffold(
              body: CommunityCalendar(
                events: [
                  (
                    id: 'event-one',
                    game: 'Race · Wii U',
                    title: 'Spring Cup',
                    detail: 'Private note',
                    start: start,
                    end: finish,
                  ),
                ],
                loading: false,
                stale: stale,
                games: games,
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
      }

      await render(end, stale: true);
      await tester.tap(find.text('Today'));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Event details'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Event details'));
      await tester.pumpAndSettle();
      final button = find.widgetWithText(OutlinedButton, 'Add to calendar');
      await tester.ensureVisible(find.text('Add to calendar'));
      await tester.pumpAndSettle();
      expect(tester.widget<OutlinedButton>(button).onPressed, isNull);
      expect(find.text('Wii U'), findsOneWidget);
      expect(find.textContaining('Starts ·'), findsOneWidget);
      expect(find.textContaining('Ends ·'), findsOneWidget);
      final revised = end.add(const Duration(hours: 1));
      await render(revised);
      await tester.ensureVisible(find.text('Add to calendar'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Add to calendar'));
      await tester.pumpAndSettle();
      expect(calls.single.method, 'draft');
      expect(calls.single.arguments, {
        'title': 'Spring Cup',
        'game': 'Race · Wii U',
        'start': start.millisecondsSinceEpoch,
        'end': revised.millisecondsSinceEpoch,
      });
      expect(find.text('Could not open a calendar app.'), findsOneWidget);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(find.text('Event details'), findsOneWidget);
      expect(find.text('Spring Cup'), findsOneWidget);
      expect(find.text('Add to calendar'), findsNothing);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('ended events have no calendar action', (tester) async {
    final end = DateTime.now();
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: FluxerLocalizations.localizationsDelegates,
        home: Scaffold(
          body: CommunityCalendar(
            events: [
              (
                id: 'old',
                game: 'Race',
                title: 'Finished cup',
                detail: '',
                start: end.subtract(const Duration(hours: 1)),
                end: end,
              ),
            ],
            loading: false,
          ),
        ),
      ),
    );
    await tester.tap(find.text('Today'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(find.text('Event details'), 150);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Event details'));
    await tester.pumpAndSettle();
    expect(find.text('Event ended'), findsOneWidget);
    expect(find.text('Add to calendar'), findsNothing);
  });
}
