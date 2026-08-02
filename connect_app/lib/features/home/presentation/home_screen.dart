import 'package:flutter/material.dart';

import '../../../shared/theme/colors.dart';
import '../../../shared/theme/typography.dart';
import '../../../shared/widgets/glass_card.dart';
import '../../../shared/widgets/section_title.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ConnectColors.background,

      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [

            const SizedBox(height: 10),

            const Text(
              "Good Evening 👋",
              style: ConnectTypography.caption,
            ),

            const SizedBox(height: 8),

            const Text(
              "Shashank",
              style: ConnectTypography.display,
            ),

            const SizedBox(height: 30),

            Container(
              height: 58,
              decoration: BoxDecoration(
                color: ConnectColors.surface,
                borderRadius: BorderRadius.circular(18),
              ),
              child: const TextField(
                decoration: InputDecoration(
                  border: InputBorder.none,
                  prefixIcon: Icon(Icons.search),
                  hintText: "Search activities...",
                ),
              ),
            ),

            const SizedBox(height: 35),

            const SectionTitle(
              title: "Nearby Activities",
            ),

            const SizedBox(height: 18),

            GlassCard(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: const [

                  Text(
                    "⚽ Football Tonight",
                    style: ConnectTypography.title,
                  ),

                  SizedBox(height: 10),

                  Text(
                    "Koramangala",
                    style: ConnectTypography.body,
                  ),

                  SizedBox(height: 6),

                  Text(
                    "7:30 PM",
                    style: ConnectTypography.caption,
                  ),

                  SizedBox(height: 14),

                  Text(
                    "8 / 10 Joined",
                    style: ConnectTypography.body,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            const SectionTitle(
              title: "Trending",
            ),

            const SizedBox(height: 18),

            GlassCard(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: const [

                  Text(
                    "🏸 Badminton",
                    style: ConnectTypography.title,
                  ),

                  SizedBox(height: 8),

                  Text(
                    "Cubbon Park",
                    style: ConnectTypography.body,
                  ),

                ],
              ),
            ),

            const SizedBox(height: 100),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: ConnectColors.primary,
        onPressed: () {},
        icon: const Icon(Icons.add),
        label: const Text("Create"),
      ),

      bottomNavigationBar: NavigationBar(
        backgroundColor: ConnectColors.surface,
        destinations: const [

          NavigationDestination(
            icon: Icon(Icons.home),
            label: "",
          ),

          NavigationDestination(
            icon: Icon(Icons.explore),
            label: "",
          ),

          NavigationDestination(
            icon: Icon(Icons.add_circle_outline),
            label: "",
          ),

          NavigationDestination(
            icon: Icon(Icons.notifications),
            label: "",
          ),

          NavigationDestination(
            icon: Icon(Icons.person),
            label: "",
          ),
        ],
      ),
    );
  }
}