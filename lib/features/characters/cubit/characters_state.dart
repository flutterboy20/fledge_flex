part of 'characters_cubit.dart';

@freezed
sealed class CharactersState with _$CharactersState {
  const factory loading() = CharactersLoading;

  /// The first load failed: nothing to show.
  const factory failure(AppFailure failure) = CharactersFailure;

  /// [nextPage] is null when the last page is loaded (`info.next` was null).
  /// [loadMoreFailure]: the next page failed, items stay, inline retry shows.
  /// [refreshFailure]: pull to refresh failed, items stay, a SnackBar shows.
  const factory loaded({
    required List<Character> items,
    int? nextPage,
    @Default(false) bool isLoadingMore,
    AppFailure? loadMoreFailure,
    AppFailure? refreshFailure,
  }) = CharactersLoaded;
}
