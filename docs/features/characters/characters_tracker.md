# Characters · tracker

Status: `todo` · `doing` · `done` · `blocked`

| # | Task | Status | Note for next task |
|---|---|---|---|
| 1 | First page grid, end to end | done | `CharactersRepository.getCharacters(page)` → `Result<CharactersPageDto>` (`info.next`, `results`); `CharactersState.loaded(items, nextPage?)` only, add loadMore/refresh fields in #3/#4. `Character` has id/name/status/species/image: add gender/origin/location in #5. |
| 2 | Status dot | done | `StatusColors` ThemeExtension in `core/theme/status_colors.dart` (`StatusColors.of(context)`), on both themes. `StatusDot` scales with text, has a semantics label; `CharacterStatus.label(l10n)` lives next to it. Checked on Nokia G21 light + dark + 1.5×. |
| 3 | Infinite scroll | done | `CharactersState.loaded` now has `isLoadingMore`, `loadMoreFailure`, `refreshFailure`. Grid is a `CustomScrollView` (key `character_grid`) with a footer (`load_more_loader` / `load_more_retry`); auto-load pauses while `loadMoreFailure` is set. `_generation` drops a page that lands after page 1 was replaced. Device: pages 2–3 loaded once each. Failed-page inline retry covered by unit test only, not walked on device (needs airplane mode). |
| 4 | Pull to refresh | done | `RefreshIndicator` → `refresh()`; failure keeps items and shows a SnackBar via `BlocListener` on `refreshFailure`. Device: refresh reloaded page 1. Failure SnackBar not walked on device. |
| 5 | Detail screen + deep link | done | `Character` now has `gender`, `origin`/`location` (`CharacterPlace(name)`). `CharacterDetailPage.path = 'characters/:id'` nested under `/`, `CharacterDetailPage.location(id)` to push. Android deep link scheme `fledgeflex://app/characters/<id>` (manifest intent filter); iOS URL type not added. Device: tap → detail, back keeps scroll; `adb shell am start -a android.intent.action.VIEW -d fledgeflex://app/characters/1 com.example.fledge_flex.dev` opens detail; `/characters/abc` → `RouteErrorPage`. |
