import 'package:bloc_test/bloc_test.dart';
import 'package:fledge_flex/core/result/app_failure.dart';
import 'package:fledge_flex/features/characters/cubit/characters_cubit.dart';
import 'package:fledge_flex/features/characters/data/models/character.dart';
import 'package:fledge_flex/features/characters/view/characters_view.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

import '../../../helpers/helpers.dart';

class _MockCharactersCubit extends MockCubit<CharactersState>
    implements CharactersCubit;

const _characters = [
  Character(
    id: 1,
    name: 'Rick Sanchez',
    status: CharacterStatus.alive,
    species: 'Human',
    image: 'https://rickandmortyapi.com/api/character/avatar/1.jpeg',
  ),
  Character(
    id: 2,
    name: 'Morty Smith',
    status: CharacterStatus.alive,
    species: 'Human',
    image: 'https://rickandmortyapi.com/api/character/avatar/2.jpeg',
  ),
];

void main() {
  late _MockCharactersCubit cubit;

  setUp(() => cubit = _MockCharactersCubit());

  Future<void> pumpView(WidgetTester tester) => tester.pumpApp(
    BlocProvider<CharactersCubit>.value(
      value: cubit,
      child: const CharactersView(),
    ),
  );

  group('CharactersView', () {
    testWidgets('grid renders a card per character', (tester) async {
      when(() => cubit.state).thenReturn(
        const CharactersState.loaded(items: _characters, nextPage: 2),
      );

      await pumpView(tester);

      expect(find.byKey(const Key('character_grid')), findsOneWidget);
      expect(find.byKey(const Key('character_card_1')), findsOneWidget);
      expect(find.byKey(const Key('character_card_2')), findsOneWidget);
      expect(find.text('Rick Sanchez'), findsOneWidget);
      expect(find.text('Morty Smith'), findsOneWidget);
    });

    testWidgets('error view shows Retry and Retry calls load', (tester) async {
      when(() => cubit.state)
          .thenReturn(const CharactersState.failure(NetworkFailure()));
      when(() => cubit.load()).thenAnswer((_) async {});

      await pumpView(tester);
      await tester.tap(find.byKey(const Key('retry_button')));

      verify(() => cubit.load()).called(1);
    });
  });
}
