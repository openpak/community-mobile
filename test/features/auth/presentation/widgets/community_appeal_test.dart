import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/auth/domain/enforcement_notice.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/community_appeal.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/suspended_account_screen.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../../../helpers/pump_fluxer_app.dart';

void main() {
  testWidgets('a player without a notice can read the address and cancel', (
    tester,
  ) async {
    await tester.pumpWidget(
      pumpFluxerApp(
        child: Scaffold(
          body: SuspendedAccountScreen(notice: null, onBack: () {}),
        ),
      ),
    );
    await tester.tap(find.text('How to appeal'));
    await tester.pumpAndSettle();
    expect(find.textContaining(communityContact), findsOneWidget);
    await tester.tap(find.text('Close'));
    await tester.pumpAndSettle();
    expect(find.textContaining(communityContact), findsNothing);
  });

  testWidgets(
    'only the public address reaches the mail app and remains available if opening fails',
    (tester) async {
      Uri? opened;
      await tester.pumpWidget(
        pumpFluxerApp(
          child: Scaffold(
            body: CommunityAppeal(
              compose: (uri) async {
                opened = uri;
                return false;
              },
            ),
          ),
        ),
      );
      await tester.tap(find.text('How to appeal'));
      await tester.pumpAndSettle();
      expect(opened, isNull);
      await tester.tap(find.text('Email'));
      await tester.pumpAndSettle();
      expect(opened.toString(), 'mailto:contact@openpak.org');
      expect(find.text(communityContact), findsOneWidget);
    },
  );

  testWidgets(
    'a decision keeps the deadline and reference but uses OpenPak contact',
    (tester) async {
      const notice = EnforcementNotice(
        kind: 'ban',
        permanent: true,
        summary: 'Test decision',
        decisionId: 'example-234',
        appeal: EnforcementNoticeAppeal(
          email: 'other@example.invalid',
          accountHasEmail: true,
          deadline: '14 January',
        ),
      );
      await tester.pumpWidget(
        pumpFluxerApp(
          child: Scaffold(
            body: SingleChildScrollView(
              child: SuspendedAccountScreen(notice: notice, onBack: () {}),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.textContaining('example-234'), findsOneWidget);
      expect(
        find.textContaining('14 January', findRichText: true),
        findsOneWidget,
      );
      expect(
        find.textContaining('other@example.invalid', findRichText: true),
        findsNothing,
      );
      expect(find.text(communityContact), findsWidgets);
    },
  );
}
