import 'package:fledge_flex/core/widgets/app_network_image.dart';
import 'package:fledge_flex/features/characters/data/models/character.dart';
import 'package:fledge_flex/features/characters/view/character_detail_page.dart';
import 'package:fledge_flex/features/characters/view/widgets/status_dot.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Image, name, status dot and species of one character. Tap opens its
/// detail screen.
class CharacterCard extends StatelessWidget {
  const new({required this.character, super.key});

  final Character character;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      key: Key('character_card_${character.id}'),
      clipBehavior: Clip.antiAlias,
      margin: EdgeInsets.zero,
      child: InkWell(
        onTap: () => context.push(CharacterDetailPage.location(character.id)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: AppNetworkImage(
                character.image,
                width: double.infinity,
                height: double.infinity,
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    character.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleSmall,
                  ),
                  Row(
                    children: [
                      StatusDot(character.status),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          character.species,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
