import 'package:flutter/material.dart';

import '../../../core/constants/app_assets.dart';

/// Full-screen hero image for the home screen.
class HomeHero extends StatelessWidget {
  const HomeHero({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: Image.asset(
        AppAssets.heroImage,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => Container(
          color: const Color(0xFF2D1F3D),
          child: const Center(
            child: Icon(
              Icons.spa_rounded,
              size: 80,
              color: Colors.white24,
            ),
          ),
        ),
      ),
    );
  }
}
