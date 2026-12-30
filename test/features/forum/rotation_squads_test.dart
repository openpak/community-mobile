import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/forum/presentation/community_boards.dart';
import 'package:fluxer_app/features/forum/presentation/rotation_squads.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  late Dio api;
  late DateTime end;
  late EventCard event;
  late List<Object?> requests;
  late List<Object?> rooms;
  late int status;
  late int offset;
  Completer<void>? delay;

  setUp(() {
    delay = null;
    requests = [];
    rooms = [];
    status = 200;
    offset = 0;
    final start = DateTime.now().subtract(const Duration(minutes: 1));
    end = start.add(const Duration(hours: 2));
    event = (
      id: 's3/${start.millisecondsSinceEpoch ~/ 1000}',
      game: 'Splatoon 3',
      title: 'Stage rotation',
      detail: 'Regular Battle · Turf War',
      start: start,
      end: end,
    );
    api = Dio();
    api.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          expect(options.path, '/users/@me/openpak/squads');
          expect(options.method, 'POST');
          requests.add(options.data);
          if (delay != null) {
            await delay!.future;
          }
          final response = Response<Object?>(
            requestOptions: options,
            statusCode: status,
            data: status == 204
                ? null
                : {
                    'end': end.millisecondsSinceEpoch + offset,
                    'modes': ['regular', 'open'],
                    'rooms': rooms,
                  },
          );
          if (status >= 400) {
            handler.reject(
              DioException(requestOptions: options, response: response),
            );
          } else {
            handler.resolve(response);
          }
        },
      ),
    );
  });
  tearDown(() => api.close(force: true));

  Widget screen({
    String user = '1',
    bool calendar = false,
    bool stale = false,
  }) => ProviderScope(
    overrides: [
      currentUserIdProvider.overrideWithValue(user),
      fluxerDioProvider.overrideWithValue(api),
    ],
    child: MaterialApp(
      home: Scaffold(
        body: calendar
            ? CommunityCalendar(events: [event], loading: false, stale: stale)
            : SingleChildScrollView(
                child: RotationSquads(slot: event.id, end: end),
              ),
      ),
    ),
  );

  Future<void> tap(WidgetTester tester, String text) async {
    final button = find.text(text);
    await tester.ensureVisible(button);
    await tester.pumpAndSettle();
    await tester.tap(button);
    await tester.pumpAndSettle();
  }

  const room = {
    'id': 'f9487e4f-2ac5-4e8d-a5af-e489ab055107',
    'host': 'Pilot',
    'mode': 'open',
    'capacity': 3,
    'count': 1,
    'hosting': false,
  };

  testWidgets('phone calendar requires deliberate discovery and host action', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(320, 640));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(screen(calendar: true));
    await tester.tap(find.text('Today'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(find.text('Event details'), 150);
    await tap(tester, 'Event details');
    expect(requests, isEmpty);
    await tap(tester, 'Find a squad');
    expect(requests.single, {'slot': event.id, 'action': 'list'});
    expect(find.text('No squads yet.'), findsOneWidget);
    await tap(tester, '3');
    rooms = [
      {
        ...room,
        'hosting': true,
        'members': ['Pilot'],
      },
    ];
    await tap(tester, 'Host Anarchy (Open)');
    expect(requests.last, {
      'slot': event.id,
      'action': 'create',
      'mode': 'open',
      'capacity': 3,
    });
    expect(find.text('Players · Pilot'), findsOneWidget);
    status = 204;
    await tap(tester, 'Close squad');
    expect(requests.last, {
      'slot': event.id,
      'action': 'leave',
      'room': room['id'],
    });
    expect(find.text('Players · Pilot'), findsNothing);
    expect(tester.takeException(), isNull);
  });
  testWidgets('membership, refresh and leaving use only server room IDs', (
    tester,
  ) async {
    rooms = [room];
    await tester.pumpWidget(screen());
    await tap(tester, 'Find a squad');
    expect(find.textContaining('Players ·'), findsNothing);
    rooms = [
      {
        ...room,
        'count': 2,
        'members': ['Pilot', 'Guest'],
      },
    ];
    await tap(tester, 'Join squad');
    expect(requests.last, {
      'slot': event.id,
      'action': 'join',
      'room': room['id'],
    });
    expect(find.text('Players · Pilot, Guest'), findsOneWidget);
    await tap(tester, 'Refresh squads');
    status = 204;
    await tap(tester, 'Leave squad');
    expect(requests.last, {
      'slot': event.id,
      'action': 'leave',
      'room': room['id'],
    });
    expect(find.textContaining('Guest'), findsNothing);
  });
  testWidgets('full rooms, racing joins, wrong expiry and invalid rosters', (
    tester,
  ) async {
    rooms = [
      {...room, 'count': 3},
    ];
    await tester.pumpWidget(screen());
    await tap(tester, 'Find a squad');
    await tap(tester, 'Squad full');
    expect(requests, hasLength(1));
    rooms = [room];
    await tap(tester, 'Refresh squads');
    status = 409;
    await tap(tester, 'Join squad');
    expect(find.textContaining('no longer available'), findsOneWidget);
    status = 200;
    offset = 1;
    await tap(tester, 'Find a squad');
    expect(find.textContaining('Refresh the schedule'), findsOneWidget);
    offset = 0;
    rooms = [
      {
        ...room,
        'members': ['wrong'],
      },
    ];
    await tap(tester, 'Find a squad');
    expect(find.textContaining('wrong'), findsNothing);
    expect(find.textContaining('Refresh the schedule'), findsOneWidget);
  });
  testWidgets('account switch cancels in-flight reads and removes rosters', (
    tester,
  ) async {
    rooms = [
      {
        ...room,
        'hosting': true,
        'members': ['Pilot'],
      },
    ];
    await tester.pumpWidget(screen());
    await tap(tester, 'Find a squad');
    expect(find.text('Players · Pilot'), findsOneWidget);
    delay = Completer<void>();
    await tester.tap(find.text('Refresh squads'));
    await tester.pump();
    await tester.pumpWidget(screen(user: '2'));
    delay!.complete();
    await tester.pumpAndSettle();
    expect(find.textContaining('Pilot'), findsNothing);
    expect(find.text('Find a squad'), findsOneWidget);
  });
  testWidgets('rotation expiry removes pending controls', (tester) async {
    end = DateTime.now().add(const Duration(seconds: 5));
    await tester.pumpWidget(screen());
    expect(find.text('Find a squad'), findsOneWidget);
    await tester.pump(const Duration(seconds: 6));
    expect(find.text('Find a squad'), findsNothing);
    expect(requests, isEmpty);
  });

  testWidgets('stale calendar cannot open a squad', (tester) async {
    await tester.pumpWidget(screen(calendar: true, stale: true));
    await tester.tap(find.text('Today'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(find.text('Event details'), 150);
    await tap(tester, 'Event details');
    expect(find.text('Find a squad'), findsNothing);
    expect(requests, isEmpty);
  });

  testWidgets('access loss clears the previous roster without a retry', (
    tester,
  ) async {
    rooms = [
      {
        ...room,
        'hosting': true,
        'members': ['Pilot'],
      },
    ];
    await tester.pumpWidget(screen());
    await tap(tester, 'Find a squad');
    expect(find.text('Players · Pilot'), findsOneWidget);
    status = 403;
    await tap(tester, 'Refresh squads');
    expect(find.textContaining('Pilot'), findsNothing);
    expect(find.text('Close squad'), findsNothing);
    expect(requests, hasLength(2));
  });
}
