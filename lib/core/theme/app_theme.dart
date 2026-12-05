import 'package:fledge_flex/core/theme/status_colors.dart';
import 'package:material_ui/material_ui.dart';

/// Light and dark themes from one seed color. Widgets read colors and text
/// styles from `Theme.of(context)`, never hardcoded values.
abstract final class AppTheme {
  static const MaterialColor _seed = Colors.deepPurple;

  static final ThemeData light = ThemeData(
    colorSchemeSeed: _seed,
    extensions: const [StatusColors.light],
  );

  static final ThemeData dark = ThemeData(
    colorSchemeSeed: _seed,
    brightness: Brightness.dark,
    extensions: const [StatusColors.dark],
  );
}
