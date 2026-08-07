import 'package:flutter/material.dart';

import 'colors.dart';

class ConnectGradients {
  ConnectGradients._();

  static const LinearGradient primary =
      LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      ConnectColors.primary,
      ConnectColors.accent,
    ],
  );

  static const LinearGradient dark =
      LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFF08090C),
      Color(0xFF12141A),
    ],
  );

  static const LinearGradient glass =
      LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color.fromARGB(20, 255, 255, 255),
      Color.fromARGB(8, 255, 255, 255),
    ],
  );
}