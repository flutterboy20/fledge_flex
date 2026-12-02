import 'package:bloc/bloc.dart';
import 'package:fledge_flex/core/debug/agent_log.dart';
import 'package:fledge_flex/core/result/result.dart';
import 'package:fledge_flex/core/state/safe_run.dart';
import 'package:fledge_flex/features/characters/data/characters_repository.dart';
import 'package:fledge_flex/features/characters/data/models/character.dart';
import 'package:fledge_flex/features/characters/data/models/characters_page_dto.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'characters_cubit.freezed.dart';
part 'characters_state.dart';

/// The character grid: first page, infinite scroll and pull to refresh.
class CharactersCubit extends Cubit<CharactersState>
    with SafeRun<CharactersState> {
  new(this._repository) : super(const CharactersState.loading());

  final CharactersRepository _repository;

  /// Bumped each time page 1 replaces the items, so a page still in flight
  /// from before is dropped instead of appended to the new list.
  int _generation = 0;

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
          _emitFirstPage(value);
        case Failure(:final failure):
          appLog('[CharactersCubit.load] failed: ${failure.runtimeType}');
          emit(CharactersState.failure(failure));
      }
    },
  );

  /// Appends the next page. Does nothing on the last page or while a page is
  /// already loading. A failure keeps the items and sets `loadMoreFailure`;
  /// calling it again retries that page.
  Future<void> loadMore() => safeRun(
    '[CharactersCubit.loadMore]',
    onError: (failure) => _keepItems(
      failure,
      (s) => s.copyWith(isLoadingMore: false, loadMoreFailure: failure),
    ),
    () async {
      final current = state;
      if (current is! CharactersLoaded || current.isLoadingMore) return;
      final page = current.nextPage;
      if (page == null) return;
      appLog('[CharactersCubit.loadMore] page=$page');
      final generation = _generation;
      emit(current.copyWith(isLoadingMore: true, loadMoreFailure: null));
      final result = await _repository.getCharacters(page);
      if (isClosed || generation != _generation) return;
      final latest = state;
      if (latest is! CharactersLoaded) return;
      switch (result) {
        case Success(:final value):
          emit(
            latest.copyWith(
              items: [...latest.items, ...value.results],
              nextPage: value.info.next == null ? null : page + 1,
              isLoadingMore: false,
            ),
          );
        case Failure(:final failure):
          appLog('[CharactersCubit.loadMore] failed: ${failure.runtimeType}');
          emit(latest.copyWith(isLoadingMore: false, loadMoreFailure: failure));
      }
    },
  );

  /// Reloads page 1 and replaces the items. A failure keeps the items and
  /// sets `refreshFailure` (the view shows a SnackBar).
  Future<void> refresh() => safeRun(
    '[CharactersCubit.refresh]',
    onError: (failure) =>
        _keepItems(failure, (s) => s.copyWith(refreshFailure: failure)),
    () async {
      final current = state;
      if (current is! CharactersLoaded) {
        await load();
        return;
      }
      appLog('[CharactersCubit.refresh] start');
      if (current.refreshFailure != null) {
        emit(current.copyWith(refreshFailure: null));
      }
      final result = await _repository.getCharacters(1);
      if (isClosed) return;
      switch (result) {
        case Success(:final value):
          _emitFirstPage(value);
        case Failure(:final failure):
          appLog('[CharactersCubit.refresh] failed: ${failure.runtimeType}');
          final latest = state;
          if (latest is CharactersLoaded) {
            emit(latest.copyWith(refreshFailure: failure));
          }
      }
    },
  );

  void _emitFirstPage(CharactersPageDto page) {
    _generation++;
    emit(
      CharactersState.loaded(
        items: page.results,
        nextPage: page.info.next == null ? null : 2,
      ),
    );
  }

  /// For `safeRun.onError` in methods that run with items on screen: keep
  /// them, change only what [update] says.
  CharactersState _keepItems(
    AppFailure failure,
    CharactersState Function(CharactersLoaded) update,
  ) => switch (state) {
    final CharactersLoaded loaded => update(loaded),
    _ => CharactersState.failure(failure),
  };
}
