import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/activity_model.dart';

final activityProvider = Provider<List<ActivityModel>>((ref) {
  return const [
    ActivityModel(
      id: "1",
      title: "Football Tonight",
      hostName: "Rahul",
      location: "Koramangala",
      time: "7:30 PM",
      distance: "2.3 km",
      joined: 8,
      capacity: 10,
      icon: Icons.sports_soccer,
      isTrending: true,
      isVerified: true,
    ),

    ActivityModel(
      id: "2",
      title: "Coffee Meetup",
      hostName: "Aisha",
      location: "Indiranagar",
      time: "6:00 PM",
      distance: "1.4 km",
      joined: 4,
      capacity: 8,
      icon: Icons.coffee,
    ),

    ActivityModel(
      id: "3",
      title: "Badminton Tournament",
      hostName: "Rohan",
      location: "Cubbon Park",
      time: "5:00 PM",
      distance: "3.2 km",
      joined: 12,
      capacity: 20,
      icon: Icons.sports_tennis,
      isTrending: true,
    ),
  ];
});