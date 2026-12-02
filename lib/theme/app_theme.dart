import 'package:flutter/material.dart';

class AppTheme {
  static const Color background = Color(0xFFF7F9FC);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceLight = Color(0xFFEDF2F7);
  static const Color accent = Color(0xFF0F8B78);
  static const Color blue = Color(0xFF3478C8);
  static const Color warning = Color(0xFFD58A18);
  static const Color danger = Color(0xFFD94343);
  static const Color muted = Color(0xFF667085);
  static const Color border = Color(0xFFE4E9F0);

  static ThemeData get lightTheme => ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: background,
    colorScheme: const ColorScheme.light(primary: accent, secondary: blue, surface: surface, error: danger),
    fontFamily: 'Roboto',
    appBarTheme: const AppBarTheme(backgroundColor: background, foregroundColor: Color(0xFF17212F), elevation: 0),
    cardTheme: CardThemeData(
      color: surface,
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18), side: const BorderSide(color: border)),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: surface,
      indicatorColor: accent.withValues(alpha: 0.12),
      labelTextStyle: const WidgetStatePropertyAll(TextStyle(fontSize: 11, fontWeight: FontWeight.w600)),
    ),
    navigationRailTheme: NavigationRailThemeData(
      backgroundColor: surface,
      indicatorColor: accent.withValues(alpha: 0.12),
      selectedIconTheme: const IconThemeData(color: accent),
      unselectedIconTheme: const IconThemeData(color: muted),
      selectedLabelTextStyle: const TextStyle(color: accent, fontWeight: FontWeight.w700),
      unselectedLabelTextStyle: const TextStyle(color: muted),
    ),
    sliderTheme: const SliderThemeData(activeTrackColor: accent, thumbColor: accent, inactiveTrackColor: surfaceLight),
  );
}
