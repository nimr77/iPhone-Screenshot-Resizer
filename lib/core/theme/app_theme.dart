import 'package:nocterm/nocterm.dart';

/// Central place for the visual language of the app so every feature
/// looks consistent without repeating raw colors across widgets.
abstract final class AppTheme {
  /// The theme applied to the whole application in [lib/app.dart].
  static const TuiThemeData data = TuiThemeData.catppuccinMocha;

  /// Accent color used for headings, ASCII banners and highlighted rows.
  static const Color accent = Color.fromRGB(203, 166, 247);

  /// Secondary accent used for hints / less important highlights.
  static const Color accentSoft = Color.fromRGB(148, 226, 213);

  static const Color success = Color.fromRGB(166, 227, 161);
  static const Color warning = Color.fromRGB(249, 226, 175);
  static const Color danger = Color.fromRGB(243, 139, 168);
  static const Color muted = Color.fromRGB(127, 132, 156);

  static const TextStyle title = TextStyle(
    color: accent,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle subtitle = TextStyle(color: muted);

  static const TextStyle hint = TextStyle(
    color: muted,
    fontStyle: FontStyle.italic,
  );

  static const TextStyle errorText = TextStyle(
    color: danger,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle successText = TextStyle(
    color: success,
    fontWeight: FontWeight.bold,
  );

  static BoxBorder borderFocused = BoxBorder.all(
    color: accent,
    style: BoxBorderStyle.rounded,
  );
  static BoxBorder borderUnfocused = BoxBorder.all(
    color: muted,
    style: BoxBorderStyle.rounded,
  );
}
