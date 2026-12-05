import 'package:bloc_test/bloc_test.dart';
import 'package:fledge_flex/core/result/result.dart';
import 'package:fledge_flex/features/characters/cubit/characters_cubit.dart';
import 'package:fledge_flex/features/characters/data/characters_repository.dart';
import 'package:fledge_flex/features/characters/data/models/character.dart';
import 'package:fledge_flex/features/characters/data/models/characters_page_dto.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockCharactersRepository extends Mock implements CharactersRepository;

const _rick = Character(
  id: 1,
  name: 'Rick Sanchez',
  status: CharacterStatus.alive,
  species: 'Human',
  gender: 'Male',
  origin: CharacterPlace(name: 'Earth (C-137)'),
  location: CharacterPlace(name: 'Citadel of Ricks'),
  image: 'https://rickandmortyapi.com/api/character/avatar/1.jpeg',
);

const _morty = Character(
  id: 2,
  name: 'Morty Smith',
  status: CharacterStatus.alive,
  species: 'Human',
  gender: 'Male',
  origin: CharacterPlace(name: 'Earth (C-137)'),
  location: CharacterPlace(name: 'Citadel of Ricks'),
  image: 'https://rickandmortyapi.com/api/character/avatar/2.jpeg',
);

const _summer = Character(
  id: 3,
  name: 'Summer Smith',
  status: CharacterStatus.alive,
  species: 'Human',
  gender: 'Male',
  origin: CharacterPlace(name: 'Earth (C-137)'),
  location: CharacterPlace(name: 'Citadel of Ricks'),
  image: 'https://rickandmortyapi.com/api/character/avatar/3.jpeg',
);

CharactersPageDto _page(List<Character> results, {int? next}) =>
    CharactersPageDto(
      info: PageInfo(
        next: next == null
            ? null
            : 'https://rickandmortyapi.com/api/character?page=$next',
      ),
      results: results,
    );

void main() {
  late _MockCharactersRepository repository;

  setUp(() => repository = _MockCharactersRepository());

  group('CharactersCubit.load', () {
    blocTest<CharactersCubit, CharactersState>(
      'emits [loading, loaded] with page 1 and nextPage 2 when it succeeds',
      setUp: () => when(() => repository.getCharacters(1)).thenAnswer(
        (_) async => const Success(
          CharactersPageDto(
            info: PageInfo(
              next: 'https://rickandmortyapi.com/api/character?page=2',
            ),
            results: [_rick],
          ),
        ),
      ),
      build: () => CharactersCubit(repository),
      act: (cubit) => cubit.load(),
      expect: () => const [
        CharactersState.loading(),
        CharactersState.loaded(items: [_rick], nextPage: 2),
      ],
    );

    blocTest<CharactersCubit, CharactersState>(
      'emits [loading, failure] when the first load fails',
      setUp: () =>
          when(() => repository.getCharacters(1))
              .thenAnswer((_) async => const Failure(NetworkFailure())),
      build: () => CharactersCubit(repository),
      act: (cubit) => cubit.load(),
      expect: () => const [
        CharactersState.loading(),
        CharactersState.failure(NetworkFailure()),
      ],
    );
  });

  group('CharactersCubit.loadMore', () {
    blocTest<CharactersCubit, CharactersState>(
      'emits [loadingMore, loaded] with the next page appended',
      setUp: () =>
          when(() => repository.getCharacters(2))
              .thenAnswer((_) async => Success(_page(const [_morty], next: 3))),
      build: () => CharactersCubit(repository),
      seed: () => const CharactersState.loaded(items: [_rick], nextPage: 2),
      act: (cubit) => cubit.loadMore(),
      expect: () => const [
        CharactersState.loaded(
          items: [_rick],
          nextPage: 2,
          isLoadingMore: true,
        ),
        CharactersState.loaded(items: [_rick, _morty], nextPage: 3),
      ],
    );

    blocTest<CharactersCubit, CharactersState>(
      'sets nextPage to null after the last page and stops loading',
      setUp: () =>
          when(() => repository.getCharacters(2))
              .thenAnswer((_) async => Success(_page(const [_morty]))),
      build: () => CharactersCubit(repository),
      seed: () => const CharactersState.loaded(items: [_rick], nextPage: 2),
      act: (cubit) async {
        await cubit.loadMore();
        await cubit.loadMore();
      },
      expect: () => const [
        CharactersState.loaded(
          items: [_rick],
          nextPage: 2,
          isLoadingMore: true,
        ),
        CharactersState.loaded(items: [_rick, _morty]),
      ],
      verify: (_) => verify(() => repository.getCharacters(any())).called(1),
    );

    blocTest<CharactersCubit, CharactersState>(
      'keeps the items and sets loadMoreFailure when the next page fails',
      setUp: () =>
          when(() => repository.getCharacters(2))
              .thenAnswer((_) async => const Failure(NetworkFailure())),
      build: () => CharactersCubit(repository),
      seed: () => const CharactersState.loaded(items: [_rick], nextPage: 2),
      act: (cubit) => cubit.loadMore(),
      expect: () => const [
        CharactersState.loaded(
          items: [_rick],
          nextPage: 2,
          isLoadingMore: true,
        ),
        CharactersState.loaded(
          items: [_rick],
          nextPage: 2,
          loadMoreFailure: NetworkFailure(),
        ),
      ],
    );
  });

  group('CharactersCubit.refresh', () {
    blocTest<CharactersCubit, CharactersState>(
      'replaces the items with page 1 and resets nextPage to 2',
      setUp: () => when(() => repository.getCharacters(1))
          .thenAnswer((_) async => Success(_page(const [_summer], next: 2))),
      build: () => CharactersCubit(repository),
      seed: () =>
          const CharactersState.loaded(items: [_rick, _morty], nextPage: 3),
      act: (cubit) => cubit.refresh(),
      expect: () => const [
        CharactersState.loaded(items: [_summer], nextPage: 2),
      ],
    );
  });
}
