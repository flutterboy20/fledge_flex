import 'package:material_ui/material_ui.dart';

/// Colors for a character's life status (alive, dead, unknown), registered on
/// both themes in `AppTheme`. Read with `StatusColors.of(context)`.
@immutable
class StatusColors extends ThemeExtension<StatusColors> {
  const new({required this.alive, required this.dead, required this.unknown});

  final Color alive;
  final Color dead;
  final Color unknown;

  static const light = StatusColors(
    alive: Color(0xFF2E7D32),
    dead: Color(0xFFC62828),
    unknown: Color(0xFF757575),
  );

  static const dark = StatusColors(
    alive: Color(0xFF81C784),
    dead: Color(0xFFE57373),
    unknown: Color(0xFFBDBDBD),
  );

  /// The theme's status colors, falling back to [light] if a theme lacks them.
  static StatusColors of(BuildContext context) =>
      Theme.of(context).extension<StatusColors>() ?? light;

  @override
  StatusColors copyWith({Color? alive, Color? dead, Color? unknown}) =>
      StatusColors(
        alive: alive ?? this.alive,
        dead: dead ?? this.dead,
        unknown: unknown ?? this.unknown,
      );

  @override
  StatusColors lerp(StatusColors? other, double t) {
    if (other == null) return this;
    return StatusColors(
      alive: Color.lerp(alive, other.alive, t) ?? alive,
      dead: Color.lerp(dead, other.dead, t) ?? dead,
      unknown: Color.lerp(unknown, other.unknown, t) ?? unknown,
    );
  }
}
