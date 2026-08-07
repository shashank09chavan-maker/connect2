import 'package:flutter/material.dart';

import 'colors.dart';

class ConnectTheme {
  ConnectTheme._();

  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: ConnectColors.background,

    colorScheme: const ColorScheme.dark(
      primary: ConnectColors.primary,
      secondary: ConnectColors.accent,
      surface: ConnectColors.surface,
    ),

    useMaterial3: true,

    appBarTheme: const AppBarTheme(
      elevation: 0,
      centerTitle: false,
      backgroundColor: Colors.transparent,
    ),
  );
}