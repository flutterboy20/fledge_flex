import 'package:fledge_flex/core/theme/status_colors.dart';
import 'package:fledge_flex/features/characters/data/models/character.dart';
import 'package:fledge_flex/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// A small colored dot for a [CharacterStatus]: green alive, red dead, grey
/// unknown. Screen readers hear the status name.
class StatusDot extends StatelessWidget {
  const new(this.status, {this.size = 8, super.key});

  final CharacterStatus status;
  final double size;

  @override
  Widget build(BuildContext context) {
    final colors = StatusColors.of(context);
    // Grows with the text next to it, so it stays visible at large text.
    final diameter = MediaQuery.textScalerOf(context).scale(size);
    return Semantics(
      label: status.label(context.l10n),
      child: Container(
        width: diameter,
        height: diameter,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: switch (status) {
            CharacterStatus.alive => colors.alive,
            CharacterStatus.dead => colors.dead,
            CharacterStatus.unknown => colors.unknown,
          },
        ),
      ),
    );
  }
}

extension CharacterStatusLabel on CharacterStatus {
  String label(AppLocalizations l10n) => switch (this) {
    CharacterStatus.alive => l10n.statusAlive,
    CharacterStatus.dead => l10n.statusDead,
    CharacterStatus.unknown => l10n.statusUnknown,
  };
}
