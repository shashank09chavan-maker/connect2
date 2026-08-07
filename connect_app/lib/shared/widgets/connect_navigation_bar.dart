import 'dart:ui';

import 'package:flutter/material.dart';

import '../design/colors.dart';
import '../design/radius.dart';
import '../design/shadows.dart';

class ConnectNavigationBar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onTap;

  const ConnectNavigationBar({
    super.key,
    required this.selectedIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    const icons = [
      Icons.home_rounded,
      Icons.explore_rounded,
      Icons.add_circle_rounded,
      Icons.notifications_rounded,
      Icons.person_rounded,
    ];

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(18, 0, 18, 18),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(
            ConnectRadius.xl,
          ),
          child: BackdropFilter(
            filter: ImageFilter.blur(
              sigmaX: 18,
              sigmaY: 18,
            ),
            child: Container(
              height: 72,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: .06),
                borderRadius: BorderRadius.circular(
                  ConnectRadius.xl,
                ),
                border: Border.all(
                  color: Colors.white10,
                ),
                boxShadow: ConnectShadows.soft,
              ),
              child: Row(
                mainAxisAlignment:
                    MainAxisAlignment.spaceEvenly,
                children: List.generate(
                  icons.length,
                  (index) {
                    final selected =
                        index == selectedIndex;

                    return GestureDetector(
                      onTap: () => onTap(index),
                      child: AnimatedContainer(
                        duration: const Duration(
                          milliseconds: 250,
                        ),
                        padding:
                            const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: selected
                              ? ConnectColors.primary
                                  .withValues(alpha: .15)
                              : Colors.transparent,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          icons[index],
                          size: 28,
                          color: selected
                              ? ConnectColors.primary
                              : Colors.white60,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}