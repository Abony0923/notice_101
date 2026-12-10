import 'package:material_ui/material_ui.dart';

abstract final class Gap {
  static const s = 8.0;
  static const m = 12.0;
  static const l = 16.0;
}

ThemeData appTheme(Brightness brightness) {
  final light = brightness == Brightness.light;
  final scheme =
      ColorScheme.fromSeed(
        seedColor: const Color(0xFF0891B2),
        brightness: brightness,
      ).copyWith(
        primary: light ? const Color(0xFF0891B2) : null,
        primaryContainer: light ? const Color(0xFFE6F6FA) : null,
        onPrimaryContainer: light ? const Color(0xFF0F2530) : null,
        onSurface: light ? const Color(0xFF0F2530) : null,
        error: const Color(0xFFE5484D),
      );
  return ThemeData(colorScheme: scheme);
}
