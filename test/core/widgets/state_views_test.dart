import 'package:fledge_flex/core/result/app_failure.dart';
import 'package:fledge_flex/core/widgets/empty_view.dart';
import 'package:fledge_flex/core/widgets/error_view.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/helpers.dart';

void main() {
  group('ErrorView', () {
    testWidgets('shows the failure message and calls onRetry', (tester) async {
      var retries = 0;
      await tester.pumpApp(
        ErrorView(failure: const NetworkFailure(), onRetry: () => retries++),
      );

      expect(find.textContaining('internet'), findsOneWidget);
      await tester.tap(find.byKey(const Key('retry_button')));
      expect(retries, 1);
    });

    testWidgets('has no retry button without onRetry', (tester) async {
      await tester.pumpApp(const ErrorView(failure: UnknownFailure()));

      expect(find.byKey(const Key('retry_button')), findsNothing);
    });
  });

  group('EmptyView', () {
    testWidgets('shows the default message', (tester) async {
      await tester.pumpApp(const EmptyView());

      expect(find.text('Nothing here yet'), findsOneWidget);
    });
  });
}
