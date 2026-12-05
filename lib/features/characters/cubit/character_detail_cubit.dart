import 'package:bloc/bloc.dart';
import 'package:fledge_flex/core/debug/agent_log.dart';
import 'package:fledge_flex/core/result/result.dart';
import 'package:fledge_flex/core/state/safe_run.dart';
import 'package:fledge_flex/features/characters/data/characters_repository.dart';
import 'package:fledge_flex/features/characters/data/models/character.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'character_detail_cubit.freezed.dart';
part 'character_detail_state.dart';

/// One character's detail screen, always fetched by id (so a deep link works).
class CharacterDetailCubit extends Cubit<CharacterDetailState>
    with SafeRun<CharacterDetailState> {
  new(this._repository) : super(const CharacterDetailState.loading());

  final CharactersRepository _repository;

  Future<void> load(int id) => safeRun(
    '[CharacterDetailCubit.load]',
    onError: CharacterDetailState.failure,
    () async {
      appLog('[CharacterDetailCubit.load] id=$id');
      emit(const CharacterDetailState.loading());
      final result = await _repository.getCharacter(id);
      if (isClosed) return;
      switch (result) {
        case Success(:final value):
          emit(CharacterDetailState.loaded(value));
        case Failure(:final failure):
          appLog('[CharacterDetailCubit.load] failed: ${failure.runtimeType}');
          emit(CharacterDetailState.failure(failure));
      }
    },
  );
}
