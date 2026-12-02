import 'package:fledge_flex/core/debug/agent_log.dart';
import 'package:fledge_flex/core/debug/error_reporter.dart';
import 'package:fledge_flex/core/router/route_error_page.dart';
import 'package:fledge_flex/features/characters/view/character_detail_page.dart';
import 'package:fledge_flex/features/characters/view/characters_page.dart';
import 'package:go_router/go_router.dart';

/// The app's single router. Each page owns its path: `static const path`.
///
/// Auth guard, once an auth feature exists:
/// ```dart
/// redirect: (context, state) {
///   final loggedIn = context.read<SessionCubit>().state.isLoggedIn;
///   final atLogin = state.matchedLocation == LoginPage.path;
///   if (!loggedIn && !atLogin) return LoginPage.path;
///   if (loggedIn && atLogin) return CharactersPage.path;
///   return null;
/// },
/// ```
final GoRouter appRouter = GoRouter(
  initialLocation: CharactersPage.path,
  errorBuilder: routeErrorBuilder,
  routes: [
    GoRoute(
      path: CharactersPage.path,
      builder: (context, state) => const CharactersPage(),
      routes: [
        GoRoute(
          path: CharacterDetailPage.path,
          builder: (context, state) {
            final id = int.tryParse(state.pathParameters['id'] ?? '');
            if (id == null) {
              appLog('[router] bad character id in ${state.uri.path}');
              return const RouteErrorPage();
            }
            return CharacterDetailPage(id: id);
          },
        ),
      ],
    ),
  ],
)..routerDelegate.addListener(_trackRoute);

/// Crash reports carry the current route pattern (`/users/:id`, never the
/// filled-in path), so a crash says which screen it came from.
void _trackRoute() => setCrashContext(
  'route',
  appRouter.routerDelegate.currentConfiguration.fullPath,
);
