import 'package:flutter/material.dart';
import 'models.dart';

ThemeData buildTheme(AppMeta app) {
  final b = app.brand;
  final t = app.typography;
  final colorScheme = ColorScheme.light(
    primary: _hex(b.primary),
    secondary: _hex(b.secondary),
    background: _hex(b.background),
    surface: _hex(b.surface),
    error: _hex(b.danger),
  );
  final textTheme = TextTheme(
    displayLarge: TextStyle(
      fontFamily: t.fontFamily,
      fontWeight: FontWeight.w700,
      fontSize: t.scale.display,
    ),
    headlineLarge: TextStyle(
      fontFamily: t.fontFamily,
      fontWeight: FontWeight.w600,
      fontSize: t.scale.h1,
    ),
    headlineMedium: TextStyle(
      fontFamily: t.fontFamily,
      fontWeight: FontWeight.w600,
      fontSize: t.scale.h2,
    ),
    titleMedium: TextStyle(
      fontFamily: t.fontFamily,
      fontWeight: FontWeight.w600,
      fontSize: t.scale.h3,
    ),
    bodyMedium: TextStyle(
      fontFamily: t.fontFamily,
      fontWeight: FontWeight.w400,
      fontSize: t.scale.body,
    ),
    labelSmall: TextStyle(
      fontFamily: t.fontFamily,
      fontWeight: FontWeight.w400,
      fontSize: t.scale.overline,
    ),
  );
  return ThemeData(
    colorScheme: colorScheme,
    scaffoldBackgroundColor: _hex(b.background),
    useMaterial3: true,
    textTheme: textTheme,
    appBarTheme: AppBarTheme(
      backgroundColor: _hex(b.surface),
      foregroundColor: _hex(b.secondary),
      elevation: 0,
    ),
    chipTheme: ChipThemeData(
      backgroundColor: const Color(0xFFF3F4F6),
      selectedColor: _hex(b.primary).withOpacity(.12),
      labelStyle: TextStyle(color: _hex(b.secondary)),
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: _hex(b.surface),
      selectedItemColor: _hex(b.primary),
      unselectedItemColor: _hex(b.muted),
      showUnselectedLabels: true,
      elevation: 8,
    ),
  );
}

Color _hex(String hex) {
  final v = hex.replaceAll('#', '');
  return Color(int.parse('FF$v', radix: 16));
}
