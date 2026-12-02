# Characters · plan

> Users browse Rick and Morty characters in an infinite 2-column grid and open one to see its details.

Source: verbal ticket (2026-12-02)

## Acceptance criteria
1. Home shows characters in a 2-column grid. Each card: image, name, status dot (green alive, red dead, grey unknown) and species.
2. Data from `GET https://rickandmortyapi.com/api/character` (no key). Response: `info {count, pages, next, prev}` and `results [{id, name, status, species, gender, image, origin{name}, location{name}}]`.
3. Infinite scroll: load the next page (`?page=N`) near the bottom; stop when `info.next` is null.
4. First load shows a loading view. Next pages show a small loader at the bottom of the grid.
5. First load fails: full error view with Retry. A later page fails: inline retry at the bottom, already loaded items stay.
6. Pull to refresh reloads page 1.
7. Tapping a card opens the detail screen at `/characters/:id`: large image, name, status, species, gender, origin, last known location. It loads with `GET /character/{id}`, so a deep link works.

## Scope
- In: grid, infinite scroll, pull to refresh, detail screen, deep link, ValueKeys for Marionette.
- Out (not now): search, filters (next feature), favorites, offline cache.

## Decisions
- Grid at `/` (`CharactersPage.path`), detail nested as `characters/:id` → full path `/characters/:id`: back from a deep link lands on the grid. Placeholder `lib/features/home/` + its test are deleted.
- Dev flavor uses the real API (`USE_MOCK_API: false`, already set). Base URL already in all 3 `env/*.json`. JSON fixtures only under `test/`.
- One `CharactersRepository` (`getCharacters(page)`, `getCharacter(id)`), concrete, lazy singleton in DI.
- Two cubits: `CharactersCubit` (load, loadMore, refresh) and `CharacterDetailCubit` (load(id)): one per screen.
- `CharactersState` sealed: `loading` · `failure(AppFailure)` · `loaded(items, nextPage?, isLoadingMore, loadMoreFailure?, refreshFailure?)`. `nextPage == null` ⇔ `info.next == null` → no more loads.
- `CharacterStatus` enum `alive/dead/unknown`; any unexpected string parses to `unknown` (API sends `"Alive"`, `"Dead"`, `"unknown"`).
- Refresh failure with items shown: keep items, show a SnackBar (`BlocListener`). First-load failure: full `ErrorView`.
- Status dot colors from a new `StatusColors` ThemeExtension in `core/theme` (light + dark), not hardcoded.
- Keys: `character_grid`, `character_card_<id>`, `retry_button` (core `ErrorView` key renamed from `error_retry`, app-wide), `load_more_retry` (inline), `detail_screen`.
- Android toolchain moved to Gradle 9.5.0 / AGP 9.3.1 / built-in Kotlin (`android.builtInKotlin=true`), release uses `proguard-android-optimize.txt`: Flutter 3.50.1 refuses older AGP/Gradle. Generated `*.g.dart`/`*.freezed.dart` excluded from analyze.
- Detail always fetches by id (no `extra` passing); bad id (`/characters/abc`) → `RouteErrorPage` via `int.tryParse`.

## Code map
- Touches: `lib/features/characters/{data,cubit,view}/`, `lib/core/router/app_router.dart`, `lib/core/di/injection.dart`, `lib/core/theme/app_theme.dart`, `lib/core/widgets/error_view.dart` (key), `lib/l10n/arb/app_{en,es}.arb`
- Delete: `lib/features/home/`, `test/features/home/`; update `test/app/view/app_test.dart` (expects `HomePage`)
- Reuse: `core/network/api_guard.dart` (`guard`), `core/state/safe_run.dart`, `core/widgets/{error_view,empty_view,app_network_image}.dart`, `test/helpers/pump_app.dart`
- Copy patterns from: rule examples in `.claude/rules/state.md` / `network.md` (no feature yet)
- Gotchas: `test/core/widgets/state_views_test.dart` uses `error_retry` → update with the rename. API 404 body is `{"error": ...}`, not `message` (`_serverMessage` falls back; UI shows the localized failure anyway). `app_test` pumps the real router → needs a mocked repo registered in get_it.

## API
| Method | Path | Request | Response |
|---|---|---|---|
| GET | `/character` | `?page=N` (1-based) | `info {count, pages, next, prev}`, `results [Character]` |
| GET | `/character/{id}` | – | `Character` (404 `{"error": "Character not found"}`) |

## Test plan
Types: unit, widget
- Unit · repository: parses the page JSON; maps the Dio error to a failure
- Unit · CharactersCubit: first load success; first load failure; loadMore appends; stops at the last page; refresh resets to page 1; loadMore failure keeps items (suggested, kept)
- Unit · CharacterDetailCubit: load success and failure
- Widget: grid renders cards; error view shows Retry and Retry calls load; tapping a card navigates to the detail screen

## Risks / open questions
- Test device "real Android phone (see CLAUDE.md)": CLAUDE.md has no device entry yet. Add the device id to Project notes before the first device check.
