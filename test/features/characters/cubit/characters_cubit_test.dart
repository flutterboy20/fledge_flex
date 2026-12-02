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
  image: 'https://rickandmortyapi.com/api/character/avatar/1.jpeg',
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
}
