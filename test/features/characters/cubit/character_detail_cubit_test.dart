import 'package:bloc_test/bloc_test.dart';
import 'package:fledge_flex/core/result/result.dart';
import 'package:fledge_flex/features/characters/cubit/character_detail_cubit.dart';
import 'package:fledge_flex/features/characters/data/characters_repository.dart';
import 'package:fledge_flex/features/characters/data/models/character.dart';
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

void main() {
  late _MockCharactersRepository repository;

  setUp(() => repository = _MockCharactersRepository());

  group('CharacterDetailCubit.load', () {
    blocTest<CharacterDetailCubit, CharacterDetailState>(
      'emits [loading, loaded] when it succeeds',
      setUp: () =>
          when(() => repository.getCharacter(1))
              .thenAnswer((_) async => const Success(_rick)),
      build: () => CharacterDetailCubit(repository),
      act: (cubit) => cubit.load(1),
      expect: () => const [
        CharacterDetailState.loading(),
        CharacterDetailState.loaded(_rick),
      ],
    );

    blocTest<CharacterDetailCubit, CharacterDetailState>(
      'emits [loading, failure] when it fails',
      setUp: () =>
          when(() => repository.getCharacter(1))
              .thenAnswer((_) async => const Failure(NetworkFailure())),
      build: () => CharacterDetailCubit(repository),
      act: (cubit) => cubit.load(1),
      expect: () => const [
        CharacterDetailState.loading(),
        CharacterDetailState.failure(NetworkFailure()),
      ],
    );
  });
}
