import 'package:fledge_flex/core/router/route_error_page.dart';
import 'package:fledge_flex/features/characters/view/characters_page.dart';
import 'package:fledge_flex/l10n/l10n.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('routeErrorBuilder', () {
    testWidgets('shows the not-found page and goes home', (tester) async {
      final router = GoRouter(
        initialLocation: '/does-not-exist',
        errorBuilder: routeErrorBuilder,
        routes: [
          GoRoute(
            path: CharactersPage.path,
            builder: (context, state) => const Text('home'),
          ),
        ],
      );
      addTearDown(router.dispose);

      await tester.pumpWidget(
        MaterialApp.router(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          routerConfig: router,
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byType(RouteErrorPage), findsOneWidget);
      await tester.tap(find.byKey(const Key('route_error_home')));
      await tester.pumpAndSettle();
      expect(find.text('home'), findsOneWidget);
    });
  });
}
