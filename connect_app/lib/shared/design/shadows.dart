import 'package:flutter/material.dart';

class ConnectShadows {
  ConnectShadows._();

  static const List<BoxShadow> soft = [
    BoxShadow(
      color: Color.fromRGBO(0, 0, 0, 0.22),
      blurRadius: 24,
      offset: Offset(0, 10),
    ),
  ];

  static const List<BoxShadow> glow = [
    BoxShadow(
      color: Color.fromRGBO(99, 102, 241, 0.18),
      blurRadius: 36,
      spreadRadius: 2,
    ),
  ];
}