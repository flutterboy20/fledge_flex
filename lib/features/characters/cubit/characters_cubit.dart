import 'package:bloc/bloc.dart';
import 'package:fledge_flex/core/debug/agent_log.dart';
import 'package:fledge_flex/core/result/result.dart';
import 'package:fledge_flex/core/state/safe_run.dart';
import 'package:fledge_flex/features/characters/data/characters_repository.dart';
import 'package:fledge_flex/features/characters/data/models/character.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'characters_cubit.freezed.dart';
part 'characters_state.dart';

/// The character grid: loads the first page.
class CharactersCubit extends Cubit<CharactersState>
    with SafeRun<CharactersState> {
  new(this._repository) : super(const CharactersState.loading());

  final CharactersRepository _repository;

  /// Loads page 1, replacing whatever is shown.
  Future<void> load() => safeRun(
    '[CharactersCubit.load]',
    onError: CharactersState.failure,
    () async {
      appLog('[CharactersCubit.load] start');
      emit(const CharactersState.loading());
      final result = await _repository.getCharacters(1);
      if (isClosed) return;
      switch (result) {
        case Success(:final value):
          emit(
            CharactersState.loaded(
              items: value.results,
              nextPage: value.info.next == null ? null : 2,
            ),
          );
        case Failure(:final failure):
          appLog('[CharactersCubit.load] failed: ${failure.runtimeType}');
          emit(CharactersState.failure(failure));
      }
    },
  );
}
