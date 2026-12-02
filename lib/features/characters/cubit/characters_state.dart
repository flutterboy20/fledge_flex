part of 'characters_cubit.dart';

@freezed
sealed class CharactersState with _$CharactersState {
  const factory loading() = CharactersLoading;

  /// The first load failed: nothing to show.
  const factory failure(AppFailure failure) = CharactersFailure;

  /// [nextPage] is null when the last page is loaded (`info.next` was null).
  const factory loaded({required List<Character> items, int? nextPage}) =
      CharactersLoaded;
}
