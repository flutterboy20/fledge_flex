part of 'character_detail_cubit.dart';

@freezed
sealed class CharacterDetailState with _$CharacterDetailState {
  const factory loading() = CharacterDetailLoading;

  const factory failure(AppFailure failure) = CharacterDetailFailure;

  const factory loaded(Character character) = CharacterDetailLoaded;
}
