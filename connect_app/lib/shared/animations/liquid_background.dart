import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../design/colors.dart';

class LiquidBackground extends StatefulWidget {
  final Widget child;

  const LiquidBackground({
    super.key,
    required this.child,
  });

  @override
  State<LiquidBackground> createState() =>
      _LiquidBackgroundState();
}

class _LiquidBackgroundState
    extends State<LiquidBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController controller;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 12),
    )..repeat();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (_, _) {
        final t = controller.value * 2 * math.pi;

        return Stack(
          children: [

            Container(
              color: ConnectColors.background,
            ),

            Positioned(
              left: 40 + math.sin(t) * 40,
              top: 80,
              child: _blob(
                240,
                ConnectColors.primary.withValues(alpha: .20),
              ),
            ),

            Positioned(
              right: 20,
              bottom: 120 + math.cos(t) * 35,
              child: _blob(
                200,
                ConnectColors.accent.withValues(alpha: .18),
              ),
            ),

            Positioned(
              left: 120,
              bottom: 40,
              child: _blob(
                180,
                Colors.purple.withValues(alpha: .12),
              ),
            ),

            widget.child,
          ],
        );
      },
    );
  }

  Widget _blob(
    double size,
    Color color,
  ) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: color,
            blurRadius: 120,
            spreadRadius: 30,
         ),
       ],
      ),
    );
  }
}