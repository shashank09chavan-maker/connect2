import 'package:flutter/material.dart';

import '../../../../shared/design/colors.dart';
import '../../../../shared/design/spacing.dart';
import '../../../../shared/design/typography.dart';
import '../../../../shared/widgets/glass_card.dart';

class ConnectPulseCard extends StatelessWidget {
  const ConnectPulseCard({super.key});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Icon(
                Icons.insights_rounded,
                color: ConnectColors.primary,
              ),
              SizedBox(width: ConnectSpacing.sm),
              Text(
                "CONNECT PULSE",
                style: ConnectTypography.title,
              ),
            ],
          ),

          SizedBox(height: ConnectSpacing.lg),

          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: const LinearProgressIndicator(
              value: .85,
              minHeight: 8,
              backgroundColor: Colors.white12,
              valueColor: AlwaysStoppedAnimation(
                ConnectColors.primary,
              ),
            ),
          ),

          SizedBox(height: ConnectSpacing.lg),

          Text(
            "VERY ACTIVE",
            style: ConnectTypography.headline,
          ),

          SizedBox(height: ConnectSpacing.sm),

          Text(
            "183 people nearby",
            style: ConnectTypography.body,
          ),

          SizedBox(height: ConnectSpacing.xs),

          Text(
            "⚽ Football is trending tonight",
            style: ConnectTypography.caption,
          ),
        ],
      ),
    );
  }
}