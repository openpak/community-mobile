import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/instance/well_known_provider.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/community_connecting.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/flow_content.dart';
import 'package:fluxer_app/material_ui.dart';

import 'package:fluxer_dart/export.dart' show WellKnownFluxerResponse;

import '../../../../helpers/pump_fluxer_app.dart';
import '../../../../helpers/test_l10n.dart';

class _Discovery extends WellKnown {
  _Discovery(this.next);
  final Future<WellKnownFluxerResponse> Function() next;

  @override
  Future<WellKnownFluxerResponse> build() => next();
}

void main() {
  testWidgets(
    'Retry restarts discovery and preserves the closed route notice',
    (tester) async {
      var attempts = 0;
      final options = RequestOptions(path: '/.well-known/fluxer');
      await tester.pumpWidget(
        pumpFluxerApp(
          overrides: [
            wellKnownProvider.overrideWith(
              () => _Discovery(() async {
                if (++attempts == 1) {
                  return await Completer<WellKnownFluxerResponse>().future;
                }
                throw DioException(
                  requestOptions: options,
                  response: Response<void>(
                    requestOptions: options,
                    statusCode: 410,
                  ),
                );
              }),
            ),
          ],
          child: const Scaffold(body: AuthFlowContent()),
        ),
      );
      await tester.pump(const Duration(seconds: 8));
      expect(attempts, 1);
      await tester.tap(find.text(testL10n.retry));
      await tester.pump();
      await tester.pump();
      expect(attempts, 2);
      expect(find.text(communityClosedMessage), findsOneWidget);
    },
  );

  testWidgets('slow discovery offers a retry without starting extra requests', (
    tester,
  ) async {
    var retries = 0;
    await tester.pumpWidget(
      pumpFluxerApp(
        child: Scaffold(body: CommunityConnecting(onRetry: () => retries++)),
      ),
    );
    await tester.pump(const Duration(seconds: 7));
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(find.text(testL10n.retry), findsNothing);
    await tester.pump(const Duration(seconds: 1));
    expect(find.textContaining('community.openpak.org'), findsOneWidget);
    expect(retries, 0);
    await tester.tap(find.text(testL10n.retry));
    await tester.pump();
    expect(retries, 1);
    expect(find.text(testL10n.retry), findsNothing);
    await tester.pump(const Duration(seconds: 8));
    expect(find.text(testL10n.retry), findsOneWidget);
  });

  testWidgets('a successful connection removes the delayed prompt', (
    tester,
  ) async {
    await tester.pumpWidget(
      pumpFluxerApp(
        child: Scaffold(
          body: CommunityConnecting(onRetry: () => fail('unexpected retry')),
        ),
      ),
    );
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 10));
    expect(tester.takeException(), isNull);
  });
}
