import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:fluxer_app/features/forum/presentation/community_boards.dart';
import 'package:fluxer_app/features/forum/presentation/guide_titles.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  test('OpenMaker accepts only the matching catalogue edition', () {
    GameCard game(int id, String console) => gameCards([
      {'id': id, 'console': console, 'name': 'Maker', 'status': 'live'},
    ], null).single;
    expect(openMakerCourses(game(10, 'Wii U'), ''), isNull);
    expect(openMakerCourses(game(1014, 'Switch'), ''), isNull);
    expect(openMakerCourses(game(1051, '3DS'), ''), isNull);
    expect(
      openMakerCourses(game(10, 'Switch'), '  ').toString(),
      'https://maker.openpak.org/browse?game=smm2',
    );
    final url = openMakerCourses(game(1014, 'Wii U'), '  星 &game=smm2#x ')!;
    expect(url.host, 'maker.openpak.org');
    expect(url.queryParameters, {'game': 'smm1', 'q': '星 &game=smm2#x'});
    expect(url.fragment, isEmpty);
  });

  for (final (id, console) in [(10, 'Switch'), (1014, 'Wii U')]) {
    testWidgets('OpenMaker details on a narrow phone for $console', (
      tester,
    ) async {
      await tester.binding.setSurfaceSize(const Size(320, 740));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      final games = gameCards([
        {'id': id, 'name': 'Maker', 'console': console, 'status': 'beta'},
      ], null);
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: FluxerLocalizations.localizationsDelegates,
          home: Scaffold(
            body: GameLibrary(
              games: games,
              posts: const {},
              open: (_) {},
              busy: false,
              refresh: () {},
            ),
          ),
        ),
      );
      expect(find.text('Browse OpenMaker'), findsNothing);
      await tester.tap(find.text('Maker'));
      await tester.pumpAndSettle();
      expect(find.text('Browse OpenMaker'), findsOneWidget);
      expect(
        find.text('Course history (browse only)'),
        console == 'Wii U' ? findsOneWidget : findsNothing,
      );
      await tester.enterText(
        find.descendant(
          of: find.byType(Dialog),
          matching: find.byType(TextField),
        ),
        'DVG-MC1-1QM',
      );
      await tester.pumpAndSettle();
      expect(find.text('Search OpenMaker'), findsOneWidget);
    });
  }

  testWidgets('guide search stays in the chosen language on a narrow phone', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(320, 740));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      const MaterialApp(
        localizationsDelegates: FluxerLocalizations.localizationsDelegates,
        home: Scaffold(body: GuideVideos()),
      ),
    );
    final field = find.byType(TextField);
    await tester.enterText(field, '  FIRST-time  ');
    await tester.pumpAndSettle();
    expect(find.text(guideTitles.values.first['en']!), findsOneWidget);
    expect(find.text(guideTitles.values.elementAt(1)['en']!), findsNothing);
    await tester.tap(find.text('English'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Español').last);
    await tester.pumpAndSettle();
    expect(tester.widget<TextField>(field).controller!.text, isEmpty);
    await tester.enterText(field, 'First-Time Setup');
    await tester.pumpAndSettle();
    expect(find.text('No matching guides.'), findsOneWidget);
    expect(find.byType(ListTile), findsNothing);
    await tester.enterText(field, '  PRIMERA VEZ  ');
    await tester.pumpAndSettle();
    expect(find.text(guideTitles.values.first['es']!), findsOneWidget);
    expect(find.text(guideTitles.values.elementAt(1)['es']!), findsNothing);
    await tester.tap(find.byTooltip('Clear search'));
    await tester.pumpAndSettle();
    expect(find.text(guideTitles.values.elementAt(1)['es']!), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('language switches video titles', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        localizationsDelegates: FluxerLocalizations.localizationsDelegates,
        home: Scaffold(body: GuideVideos()),
      ),
    );
    await tester.tap(find.text('English'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Español').last);
    await tester.pumpAndSettle();
    expect(find.text(guideTitles.values.first['es']!), findsOneWidget);
    expect(videoUrl(guideTitles.keys.first, 'es').path, contains('/es/'));
    expect(guideTitles.length, 15);
    for (final titles in guideTitles.values) {
      expect(titles.keys, unorderedEquals(guideLanguages.keys));
    }
  });
  test('half-open local dates across leap day', () {
    final start = DateTime(2028, 2, 28, 21);
    final end = DateTime(2028, 3);
    expect(parseEvent({'start': 'invalid'}), isNull);
    final event = parseEvent({
      'id': '42',
      'game': 'Kart',
      'title': 'Cup',
      'start': start.toUtc().toIso8601String(),
      'end': end.toUtc().toIso8601String(),
    })!;
    expect(occursOn(event, start), isTrue);
    expect(occursOn(event, DateTime(2028, 2, 29)), isTrue);
    expect(occursOn(event, end), isFalse);
  });
  test('regional aliases, consoles and missing data', () {
    const game = {
      'name': 'Race',
      'id': 1,
      'console': 'Wii U',
      'status': 'live',
      'title_id': 'a',
      'title_ids': ['A', 'b', 'b'],
    };
    final titles = [
      game,
      {...game, 'id': 2, 'console': 'Switch', 'status': 'beta'},
      {...game, 'id': 3, 'status': 'planned'},
    ];
    final games = gameCards(titles, [
      {'namespace': 'wiiu', 'title_id': 'a', 'players': 2},
      {'namespace': 'wiiu', 'title_id': 'B', 'players': 4},
      {'namespace': 'switch', 'title_id': 'a', 'players': 0},
    ]);
    expect(games.map((g) => g.players), [6, 0]);
    expect(games.last.status, 'Beta');
    expect(gameCards(titles, null).first.players, isNull);
  });
  testWidgets(
    'compact month marks each busy day once and keeps dates aligned',
    (tester) async {
      await tester.binding.setSurfaceSize(const Size(360, 800));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      final now = DateTime.now();
      EventCard event(int day, int hour) => (
        id: '$day-$hour',
        game: 'Kart',
        title: 'Cup $day-$hour',
        detail: 'Details',
        start: DateTime(now.year, now.month, day, hour),
        end: DateTime(now.year, now.month, day, hour + 1),
      );
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: FluxerLocalizations.localizationsDelegates,
          home: Scaffold(
            body: CommunityCalendar(
              events: [event(1, 8), event(2, 8), event(2, 10), event(2, 12)],
              loading: false,
            ),
          ),
        ),
      );
      Finder dot(int day) => find.byKey(ValueKey('event-dot-$day'));
      Size cell(int day) => tester.getSize(
        find
            .ancestor(of: find.text('$day'), matching: find.byType(InkWell))
            .first,
      );
      expect(dot(1), findsOneWidget);
      expect(dot(2), findsOneWidget);
      expect(dot(3), findsNothing);
      expect(cell(1).height, cell(2).height);
      expect(cell(2).height, cell(3).height);
      expect(find.text('+1'), findsNothing);
      expect(find.byIcon(Icons.sports_esports), findsNothing);
      expect(find.bySemanticsLabel(RegExp('3 events')), findsOneWidget);
      await tester.tap(dot(2));
      await tester.pumpAndSettle();
      for (final hour in [8, 10, 12]) {
        expect(find.text('Cup 2-$hour'), findsOneWidget);
      }
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(dot(2), findsOneWidget);
      await tester.binding.setSurfaceSize(const Size(900, 800));
      await tester.pumpAndSettle();
      expect(dot(2), findsNothing);
      expect(find.text('Cup 2-8'), findsOneWidget);
      expect(find.text('+1'), findsOneWidget);
    },
  );

  testWidgets('narrow calendar goes back from event to day to filtered month', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(320, 740));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final now = DateTime.now();
    final start = DateTime(now.year, now.month + 1, 7, 9);

    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: FluxerLocalizations.localizationsDelegates,
        home: Scaffold(
          body: CommunityCalendar(
            events: [
              (
                id: '42',
                game: 'Kart',
                title: 'Cup',
                detail: 'Cup details',
                start: start,
                end: start.add(const Duration(hours: 1)),
              ),
            ],

            loading: false,
          ),
        ),
      ),
    );
    await tester.tap(find.text('All games'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Kart').last);
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Next month'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('7'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Cup details'), findsNothing);
    await tester.tap(find.text('Cup'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Cup details'), findsOneWidget);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.textContaining('Cup details'), findsNothing);
    expect(find.text('Cup'), findsOneWidget);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.text('7'), findsOneWidget);
    expect(
      tester
          .widget<DropdownButton<String>>(find.byType(DropdownButton<String>))
          .value,
      'Kart',
    );
    await tester.tap(find.text('7'));
    await tester.pumpAndSettle();
    expect(find.text('Cup'), findsOneWidget);
    await tester.tap(find.text('Cup'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Back to day'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Cup details'), findsNothing);
    expect(find.text('Cup'), findsOneWidget);
    await tester.tap(find.text('Back to month'));
    await tester.pumpAndSettle();
    expect(find.text('7'), findsOneWidget);
  });
  test('only official artwork and supported features are used', () {
    const row = {
      'id': 42,
      'name': 'Kart',
      'console': 'Switch',
      'status': 'live',
      'features': [
        {'supported': true, 'label': 'Online races'},
        {'supported': false, 'label': 'Tournaments'},
      ],
    };
    GameCard parse(String url) => gameCards([
      {...row, 'art_url': url},
    ], null).single;
    expect(
      parse('/static/art/titles/kart.jpg?v=abc').art,
      'https://openpak.org/static/art/titles/kart.jpg?v=abc',
    );
    expect(parse('/titles/icon/0100ABCD').features, ['Online races']);
    expect(parse('/titles/icon/0100ABCD').total, 2);
    for (final url in [
      'https://other.invalid/image.jpg',
      '//other.invalid',
      '/api/account',
      '/static/art/titles/../other',
    ]) {
      expect(parse(url).art, isNull);
    }
  });

  for (final width in [320.0, 1100.0]) {
    testWidgets('Game details, presence and discussion at $width', (
      tester,
    ) async {
      await tester.binding.setSurfaceSize(Size(width, 740));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      String? opened;
      final games = gameCards(
        [
          {
            'id': 1,
            'name': 'Race',
            'console': 'Switch',
            'status': 'live',
            'title_id': 'a',
            'features': [
              {'label': 'Online races', 'supported': true},
            ],
          },
          {'id': 2, 'name': 'Kart', 'console': 'DS', 'status': 'beta'},
        ],
        [
          {'namespace': 'switch', 'title_id': 'a', 'players': 3},
        ],
      );
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: FluxerLocalizations.localizationsDelegates,
          home: Scaffold(
            body: GameLibrary(
              games: games,
              posts: const {1: 'thread'},
              open: (id) => opened = id,
              busy: false,
              refresh: () {},
            ),
          ),
        ),
      );
      expect(find.text('2 games'), findsOneWidget);
      expect(find.text('0 playing'), findsOneWidget);
      await tester.tap(find.text('Playing now'));
      await tester.pumpAndSettle();
      expect(find.text('1 game'), findsOneWidget);
      expect(find.text('Kart'), findsNothing);
      expect(find.text('3 playing'), findsOneWidget);
      await tester.tap(find.text('Race'));
      await tester.pumpAndSettle();
      expect(find.text('Online races'), findsOneWidget);
      await tester.tap(find.text('Open discussion'));
      await tester.pumpAndSettle();
      expect(opened, 'thread');
      await tester.enterText(find.byType(TextField), 'other');
      await tester.pumpAndSettle();
      expect(find.text('No matching games.'), findsOneWidget);
    });
  }

  testWidgets('desktop agenda filters games and jumps to next event', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(1180, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final now = DateTime.now();
    EventCard event(String game, int days) => (
      id: game,
      game: game,
      title: 'Cup · $game',
      detail: 'Details',
      start: DateTime(now.year, now.month, now.day + days, 14),
      end: DateTime(now.year, now.month, now.day + days, 15),
    );
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: FluxerLocalizations.localizationsDelegates,
        home: Scaffold(
          body: CommunityCalendar(
            events: [event('Kart', 0), event('Race', 2)],
            loading: false,
          ),
        ),
      ),
    );
    await tester.tap(find.text('Today'));
    await tester.pumpAndSettle();
    expect(find.text('Cup · Kart'), findsOneWidget);
    await tester.tap(find.text('All games'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Race').last);
    await tester.pumpAndSettle();
    expect(find.text('Cup · Kart'), findsNothing);
    await tester.tap(find.textContaining('Next event'));
    await tester.pumpAndSettle();
    expect(find.text('Cup · Race'), findsOneWidget);
  });
}
