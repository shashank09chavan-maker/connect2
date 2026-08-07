import 'dart:ui';

import 'package:flutter/material.dart';

import '../design/radius.dart';
import '../design/shadows.dart';
import '../design/spacing.dart';

class GlassCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onTap;
  final double borderRadius;

  const GlassCard({
    super.key,
    required this.child,
    this.padding,
    this.onTap,
    this.borderRadius = ConnectRadius.xl,
  });

  @override
  Widget build(BuildContext context) {
    final Widget content = ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: 18,
          sigmaY: 18,
        ),
        child: Container(
          padding: padding ??
              const EdgeInsets.all(
                ConnectSpacing.lg,
              ),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.05),

            borderRadius:
                BorderRadius.circular(
              borderRadius,
            ),

            border: Border.all(
              color: Colors.white12,
              width: 1,
            ),

            boxShadow: ConnectShadows.soft,
          ),
          child: child,
        ),
      ),
    );

    if (onTap != null) {
      return Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius:
              BorderRadius.circular(borderRadius),
          onTap: onTap,
          child: content,
        ),
      );
    }

    return content;
  }
}