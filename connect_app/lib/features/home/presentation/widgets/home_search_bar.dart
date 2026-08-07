import 'package:flutter/material.dart';

import '../../../../shared/design/colors.dart';
import '../../../../shared/design/radius.dart';
class HomeSearchBar extends StatelessWidget {
  const HomeSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 58,
      decoration: BoxDecoration(
        color: ConnectColors.surface,
        borderRadius: BorderRadius.circular(
          ConnectRadius.lg,
        ),
      ),
      child: const TextField(
        decoration: InputDecoration(
          border: InputBorder.none,
          prefixIcon: Icon(
            Icons.search_rounded,
          ),
          hintText: "Search activities, people, places...",
        ),
      ),
    );
  }
}