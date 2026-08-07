import 'package:flutter/material.dart';

import '../design/colors.dart';
import '../design/radius.dart';
import '../design/shadows.dart';
import '../design/spacing.dart';

class ConnectSearchBar extends StatelessWidget {
  final String hint;
  final VoidCallback? onTap;

  const ConnectSearchBar({
    super.key,
    required this.hint,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius:
            BorderRadius.circular(
          ConnectRadius.lg,
        ),
        onTap: onTap,
        child: Container(
          height: 58,

          padding:
              const EdgeInsets.symmetric(
            horizontal:
                ConnectSpacing.md,
          ),

          decoration: BoxDecoration(
            color: ConnectColors.surface,

            borderRadius:
                BorderRadius.circular(
              ConnectRadius.lg,
            ),

            border: Border.all(
              color: Colors.white10,
            ),

            boxShadow:
                ConnectShadows.soft,
          ),

          child: Row(
            children: [

              const Icon(
                Icons.search_rounded,
                color:
                    Colors.white54,
              ),

              const SizedBox(
                width:
                    ConnectSpacing.md,
              ),

              Expanded(
                child: Text(
                  hint,
                  style:
                      const TextStyle(
                    color:
                        Colors.white54,
                    fontSize: 16,
                  ),
                ),
              ),

              Container(
                width: 36,
                height: 36,

                decoration:
                    BoxDecoration(
                  color:
                      ConnectColors.primary,

                  shape:
                      BoxShape.circle,
                ),

                child: const Icon(
                  Icons.tune_rounded,
                  size: 18,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}