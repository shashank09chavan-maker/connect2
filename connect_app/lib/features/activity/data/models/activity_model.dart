import 'package:flutter/material.dart';

class ActivityModel {
  final String id;
  final String title;
  final String hostName;
  final String location;
  final String time;
  final String distance;
  final int joined;
  final int capacity;
  final IconData icon;
  final bool isTrending;
  final bool isVerified;

  const ActivityModel({
    required this.id,
    required this.title,
    required this.hostName,
    required this.location,
    required this.time,
    required this.distance,
    required this.joined,
    required this.capacity,
    required this.icon,
    this.isTrending = false,
    this.isVerified = false,
  });

  double get joinProgress => joined / capacity;

  bool get isFull => joined >= capacity;

  int get spotsLeft => capacity - joined;
}