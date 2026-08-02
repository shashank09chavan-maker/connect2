import 'package:flutter/material.dart';

import '../features/splash/presentation/splash_screen.dart';
import 'theme.dart';

class ConnectApp extends StatelessWidget {
  const ConnectApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Connect',
      theme: ConnectTheme.lightTheme,
      home: const SplashScreen(),
    );
  }
}