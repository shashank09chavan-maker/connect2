import 'package:flutter/material.dart';

import '../../../../shared/design/colors.dart';
import '../../../../shared/design/radius.dart';
import '../../../../shared/design/spacing.dart';
import '../../../../shared/design/typography.dart';
import '../../data/models/activity_model.dart';

class ActivityCard extends StatelessWidget {
  final ActivityModel activity;
  final VoidCallback onJoin;

  const ActivityCard({
    super.key,
    required this.activity,
    required this.onJoin,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: ConnectColors.card,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(
          ConnectRadius.lg,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(
          ConnectSpacing.md,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              activity.title,
              style: ConnectTypography.title,
            ),

            const SizedBox(
              height: ConnectSpacing.sm,
            ),

            Text(
              activity.location,
              style: ConnectTypography.body,
            ),

            const SizedBox(
              height: ConnectSpacing.sm,
            ),

            Row(
              children: [
                const Icon(
                  Icons.access_time,
                  size: 16,
                  color: Colors.white70,
                ),

                const SizedBox(
                  width: ConnectSpacing.xs,
                ),

                Text(
                  activity.time,
                  style: ConnectTypography.caption,
                ),

                const Spacer(),

                Text(
                  activity.distance,
                  style: ConnectTypography.caption,
                ),
              ],
            ),

            const SizedBox(
              height: ConnectSpacing.md,
            ),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: onJoin,
                child: const Text("Join"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}