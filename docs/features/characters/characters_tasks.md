# Characters · tasks

<!-- Written once by /fledge:plan-feature. Change only when the plan changes. -->

## 1. First page grid, end to end
Models (`Character`, `CharacterStatus`, `CharactersPageDto` with `info`), `CharactersRepository.getCharacters(page)`, DI, `CharactersCubit.load` (loading/failure/loaded), `CharactersPage`/`CharactersView` at `/` with a 2-column grid of cards (image via `AppNetworkImage`, name, species), `ErrorView` + `EmptyView`. Delete placeholder home; rename `ErrorView` key to `retry_button`.
- Done when: app opens on the grid with page 1 from the real API; airplane mode shows the error view, Retry loads; keys `character_grid`, `character_card_<id>`, `retry_button` present; analyze + tests green.
- Tests: unit: repository parses the page JSON, maps the Dio error to a failure; cubit first load success, first load failure. widget: grid renders cards; error view shows Retry and Retry calls load.
- Depends on: none
- Touches: `lib/features/characters/`, `lib/features/home/` (delete), `lib/core/{router,di,widgets}/`, `lib/l10n/arb/`, `test/`

## 2. Status dot
`StatusColors` ThemeExtension (alive green, dead red, unknown grey) in light + dark themes; `StatusDot` widget on each card next to species.
- Done when: cards show the right dot color in light and dark; usable at 1.5× text scale.
- Tests: none
- Depends on: 1
- Touches: `lib/core/theme/`, `lib/features/characters/view/widgets/`

## 3. Infinite scroll
`CharactersCubit.loadMore`: fetch `nextPage` near the bottom, append, stop when `info.next` is null; small loader at the grid bottom; on failure keep items and show inline retry (`load_more_retry`).
- Done when: scrolling loads page 2, 3…; no request after the last page; a failed page shows inline retry, tapping it loads that page.
- Tests: unit: cubit loadMore appends; stops at the last page; loadMore failure keeps items.
- Depends on: 1
- Touches: `lib/features/characters/{cubit,view}/`

## 4. Pull to refresh
`RefreshIndicator` → `CharactersCubit.refresh`: reload page 1, replace items, reset `nextPage`. On failure keep items and show a SnackBar.
- Done when: pull on the grid shows the spinner and resets to page 1; failed refresh keeps the grid and shows a SnackBar.
- Tests: unit: cubit refresh resets to page 1.
- Depends on: 3
- Touches: `lib/features/characters/{cubit,view}/`

## 5. Detail screen + deep link
`getCharacter(id)`, `CharacterDetailCubit.load(id)`, `CharacterDetailPage` at nested `characters/:id` (`int.tryParse`, bad id → `RouteErrorPage`): large image, name, status, species, gender, origin, last known location; loading/error states. Card tap → `context.push`.
- Done when: tap opens detail (`detail_screen`), back returns to the grid at the same scroll; `adb shell am start -d` deep link to `/characters/1` opens detail directly.
- Tests: unit: detail cubit load success and failure. widget: tapping a card navigates to the detail screen.
- Depends on: 1
- Touches: `lib/features/characters/`, `lib/core/router/`, `lib/l10n/arb/`
