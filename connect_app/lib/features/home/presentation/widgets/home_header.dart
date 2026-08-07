import 'package:flutter/material.dart';

import '../../../../shared/design/colors.dart';
import '../../../../shared/design/spacing.dart';
import '../../../../shared/design/typography.dart';
class HomeHeader extends StatelessWidget {
  final String greeting;
  final String userName;
  final String location;
  final int nearbyActivities;

  const HomeHeader({
    super.key,
    required this.greeting,
    required this.userName,
    required this.location,
    required this.nearbyActivities,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        Text(
          greeting,
          style: ConnectTypography.caption.copyWith(
            color: Colors.white70,
          ),
        ),

        const SizedBox(
          height: ConnectSpacing.sm,
        ),

        Text(
          userName,
          style: ConnectTypography.display,
        ),

        const SizedBox(
          height: ConnectSpacing.md,
        ),

        Row(
          children: [

            const Icon(
              Icons.location_on_rounded,
              color: ConnectColors.primary,
              size: 18,
            ),

            const SizedBox(
              width: ConnectSpacing.xs,
            ),

            Expanded(
              child: Text(
                location,
                style: ConnectTypography.body,
              ),
            ),
          ],
        ),

        const SizedBox(
          height: ConnectSpacing.md,
        ),

        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 12,
          ),
          decoration: BoxDecoration(
            color: ConnectColors.primary.withValues(alpha: .10),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [

              const Text(
                "🔥",
                style: TextStyle(fontSize: 18),
              ),

              const SizedBox(
                width: ConnectSpacing.sm,
              ),

              Expanded(
                child: Text(
                  "$nearbyActivities activities are happening within 5 km today",
                  style: ConnectTypography.body,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}