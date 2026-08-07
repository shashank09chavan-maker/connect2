import 'package:flutter/material.dart';

import '../../../../shared/design/colors.dart';
import '../../../../shared/design/spacing.dart';
import '../../../../shared/design/typography.dart';
import '../../../../shared/widgets/glass_card.dart';

class LiveActivityRadar extends StatelessWidget {
  const LiveActivityRadar({super.key});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Row(
            children: const [

              Icon(
                Icons.radar_rounded,
                color: ConnectColors.primary,
              ),

              SizedBox(width: ConnectSpacing.sm),

              Text(
                "LIVE ACTIVITY RADAR",
                style: ConnectTypography.title,
              ),
            ],
          ),

          SizedBox(height: ConnectSpacing.lg),

          _RadarItem(
            emoji: "⚽",
            text: "Rahul created Football Tonight",
          ),

          SizedBox(height: ConnectSpacing.md),

          _RadarItem(
            emoji: "☕",
            text: "Coffee Meetup starts in 20 min",
          ),

          SizedBox(height: ConnectSpacing.md),

          _RadarItem(
            emoji: "🚴",
            text: "Cycling Ride gained 3 participants",
          ),
        ],
      ),
    );
  }
}

class _RadarItem extends StatelessWidget {
  final String emoji;
  final String text;

  const _RadarItem({
    required this.emoji,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [

        Text(
          emoji,
          style: const TextStyle(
            fontSize: 18,
          ),
        ),

        const SizedBox(
          width: ConnectSpacing.md,
        ),

        Expanded(
          child: Text(
            text,
            style: ConnectTypography.body,
          ),
        ),
      ],
    );
  }
}