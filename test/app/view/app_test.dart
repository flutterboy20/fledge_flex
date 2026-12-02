import 'package:fledge_flex/app/app.dart';
import 'package:fledge_flex/core/di/injection.dart';
import 'package:fledge_flex/core/result/result.dart';
import 'package:fledge_flex/features/characters/data/characters_repository.dart';
import 'package:fledge_flex/features/characters/data/models/characters_page_dto.dart';
import 'package:fledge_flex/features/characters/view/characters_page.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockCharactersRepository extends Mock implements CharactersRepository;

void main() {
  group('App', () {
    setUp(() {
      final repository = _MockCharactersRepository();
      when(() => repository.getCharacters(any())).thenAnswer(
        (_) async =>
            const Success(CharactersPageDto(info: PageInfo(), results: [])),
      );
      getIt.registerSingleton<CharactersRepository>(repository);
    });

    tearDown(getIt.reset);

    testWidgets('starts on CharactersPage', (tester) async {
      await tester.pumpWidget(const App());
      await tester.pumpAndSettle();

      expect(find.byType(CharactersPage), findsOneWidget);
    });
  });
}
