import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:fledge_flex/core/result/result.dart';
import 'package:fledge_flex/features/characters/data/characters_repository.dart';
import 'package:fledge_flex/features/characters/data/models/character.dart';
import 'package:fledge_flex/features/characters/data/models/characters_page_dto.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockDio extends Mock implements Dio;

Map<String, dynamic> _fixture() => jsonDecode(
  File('test/features/characters/fixtures/characters_page.json')
      .readAsStringSync(),
) as Map<String, dynamic>;

void main() {
  late _MockDio dio;
  late CharactersRepository repository;

  setUp(() {
    dio = _MockDio();
    repository = CharactersRepository(dio);
  });

  group('CharactersRepository.getCharacters', () {
    test('parses the page JSON', () async {
      when(
        () => dio.get<Map<String, dynamic>>(
          '/character',
          queryParameters: {'page': 1},
        ),
      ).thenAnswer(
        (_) async => Response(
          requestOptions: RequestOptions(path: '/character'),
          statusCode: 200,
          data: _fixture(),
        ),
      );

      final result = await repository.getCharacters(1);

      expect(
        result,
        isA<Success<CharactersPageDto>>().having(
          (s) => s.value,
          'value',
          const CharactersPageDto(
            info: PageInfo(
              next: 'https://rickandmortyapi.com/api/character?page=2',
            ),
            results: [
              Character(
                id: 1,
                name: 'Rick Sanchez',
                status: CharacterStatus.alive,
                species: 'Human',
                gender: 'Male',
                origin: CharacterPlace(name: 'Earth (C-137)'),
                location: CharacterPlace(name: 'Citadel of Ricks'),
                image:
                    'https://rickandmortyapi.com/api/character/avatar/1.jpeg',
              ),
              Character(
                id: 8,
                name: 'Adjudicator Rick',
                status: CharacterStatus.dead,
                species: 'Human',
                gender: 'Male',
                origin: CharacterPlace(name: 'unknown'),
                location: CharacterPlace(name: 'Citadel of Ricks'),
                image:
                    'https://rickandmortyapi.com/api/character/avatar/8.jpeg',
              ),
              Character(
                id: 9,
                name: 'Agency Director',
                status: CharacterStatus.unknown,
                species: 'Human',
                gender: 'Male',
                origin: CharacterPlace(name: 'Earth (Replacement Dimension)'),
                location: CharacterPlace(name: 'Earth (Replacement Dimension)'),
                image:
                    'https://rickandmortyapi.com/api/character/avatar/9.jpeg',
              ),
            ],
          ),
        ),
      );
    });

    test('maps the Dio error to a failure', () async {
      when(
        () => dio.get<Map<String, dynamic>>(
          '/character',
          queryParameters: {'page': 1},
        ),
      ).thenThrow(
        DioException(
          requestOptions: RequestOptions(path: '/character'),
          type: DioExceptionType.connectionError,
        ),
      );

      final result = await repository.getCharacters(1);

      expect(
        result,
        isA<Failure<CharactersPageDto>>().having(
          (f) => f.failure,
          'failure',
          const NetworkFailure(),
        ),
      );
    });
  });
}
