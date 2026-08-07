import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/models/connect_pulse_data.dart';
import '../data/models/home_header_data.dart';
import '../data/models/home_state.dart';

final homeProvider = Provider<HomeState>((ref) {
  return HomeState(
    header: const HomeHeaderData(
      greeting: "Good Evening 👋",
      userName: "Shashank",
      location: "Bengaluru",
      nearbyActivities: 18,
    ),
    pulse: const ConnectPulseData(
      nearbyPeople: 126,
      trendingCategory: "Sports",
      activityLevel: "Very Active",
      progress: 0.82,
    ),
  );
});