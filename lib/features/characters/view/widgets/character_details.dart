import 'package:fledge_flex/core/widgets/app_network_image.dart';
import 'package:fledge_flex/features/characters/data/models/character.dart';
import 'package:fledge_flex/features/characters/view/widgets/status_dot.dart';
import 'package:fledge_flex/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// Detail screen body: large image, name, then one row per fact.
class CharacterDetails extends StatelessWidget {
  const new({required this.character, super.key});

  final Character character;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    return SingleChildScrollView(
      padding: EdgeInsets.only(bottom: 24 + bottomInset),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AspectRatio(
            aspectRatio: 1,
            child: AppNetworkImage(
              character.image,
              width: double.infinity,
              height: double.infinity,
              semanticLabel: character.name,
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Text(character.name, style: theme.textTheme.headlineSmall),
          ),
          _Fact(
            label: l10n.detailStatus,
            value: character.status.label(l10n),
            leading: StatusDot(character.status, size: 10),
          ),
          _Fact(label: l10n.detailSpecies, value: character.species),
          _Fact(label: l10n.detailGender, value: character.gender),
          _Fact(label: l10n.detailOrigin, value: character.origin.name),
          _Fact(label: l10n.detailLocation, value: character.location.name),
        ],
      ),
    );
  }
}

/// A label over its value, with an optional widget before the value.
class _Fact extends StatelessWidget {
  const new({required this.label, required this.value, this.leading});

  final String label;
  final String value;
  final Widget? leading;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final leading = this.leading;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: theme.textTheme.labelMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 2),
          Row(
            children: [
              if (leading != null) ...[leading, const SizedBox(width: 8)],
              Expanded(child: Text(value, style: theme.textTheme.bodyLarge)),
            ],
          ),
        ],
      ),
    );
  }
}
