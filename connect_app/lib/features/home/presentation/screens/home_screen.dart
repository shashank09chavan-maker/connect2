import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../shared/design/colors.dart';
import '../../../../shared/design/spacing.dart';
import '../../../../shared/widgets/connect_navigation_bar.dart';
import '../../../../shared/widgets/section_title.dart';

import '../../providers/home_provider.dart';

import '../../../activity/data/providers/activity_provider.dart';
import '../../../activity/presentation/widgets/activity_card.dart';

import '../widgets/category_section.dart';
import '../widgets/connect_pulse_card.dart';
import '../widgets/home_header.dart';
import '../widgets/home_search_bar.dart';
import '../widgets/live_activity_radar_card.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final home = ref.watch(homeProvider);
    final activities = ref.watch(activityProvider);

    return Scaffold(
      backgroundColor: ConnectColors.background,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            HomeHeader(
              greeting: home.header.greeting,
              userName: home.header.userName,
              location: home.header.location,
              nearbyActivities: home.header.nearbyActivities,
            ),

            const SizedBox(height: ConnectSpacing.xl),

            const ConnectPulseCard(),

            const SizedBox(height: ConnectSpacing.xl),

            const LiveActivityRadar(),

            const SizedBox(height: ConnectSpacing.xl),

            const HomeSearchBar(),

            const SizedBox(height: ConnectSpacing.lg),

            const CategorySection(),

            const SizedBox(height: ConnectSpacing.xl),

            const SectionTitle(
              title: "Happening Near You",
            ),

            const SizedBox(height: ConnectSpacing.md),

            ...activities.map(
              (activity) => Padding(
                padding: const EdgeInsets.only(
                  bottom: ConnectSpacing.lg,
                ),
                child: ActivityCard(
                  activity: activity,
                  onJoin: () {},
                ),
              ),
            ),

            const SizedBox(height: 120),
          ],
        ),
      ),
      bottomNavigationBar: ConnectNavigationBar(
        selectedIndex: 0,
        onTap: (_) {},
      ),
    );
  }
}