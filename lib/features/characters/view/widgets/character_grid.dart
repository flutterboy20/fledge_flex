import 'package:fledge_flex/features/characters/data/models/character.dart';
import 'package:fledge_flex/features/characters/view/widgets/character_card.dart';
import 'package:material_ui/material_ui.dart';

/// Two-column grid of [CharacterCard]s.
class CharacterGrid extends StatelessWidget {
  const new({required this.items, super.key});

  final List<Character> items;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      key: const Key('character_grid'),
      // Explicit padding drops the bottom system inset; add it back so the
      // last row isn't under the nav bar (edge-to-edge).
      padding: const EdgeInsets.all(12) + MediaQuery.paddingOf(context),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        // Image takes what the text leaves, so large text never overflows.
        childAspectRatio: 0.75,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) => CharacterCard(character: items[index]),
    );
  }
}
