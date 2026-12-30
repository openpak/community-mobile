import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/desktop/tray/tray_close.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store.dart';

void main() {
  testWidgets('explain once, allow dismissal, recheck host and respect Quit', (
    tester,
  ) async {
    final store = LocalSettingsStore(
      () => throw StateError('unexpected database'),
    );
    addTearDown(store.dispose);
    final prompt = TrayClosePrompt();
    final key = GlobalKey<NavigatorState>();
    await tester.pumpWidget(
      MaterialApp(navigatorKey: key, home: const Scaffold()),
    );
    var hides = 0;
    var quits = 0;
    var host = true;
    void close() {
      unawaited(
        prompt.request(
          context: key.currentState!.overlay!.context,
          store: store,
          canHide: () => host,
          hide: () => hides++,
          quit: () => quits++,
        ),
      );
    }

    close();
    close();
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsNothing);
    expect(hides + quits, 0);
    close();
    await tester.pumpAndSettle();
    host = false;
    await tester.tap(find.text('Keep running'));
    await tester.pumpAndSettle();
    expect(hides + quits, 0);
    host = true;
    close();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Quit now'));
    await tester.pumpAndSettle();
    expect(quits, 1);
    expect(hides, 0);
    close();
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(hides, 1);
    close();
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsNothing);
    expect(hides, 2);
  });
}
