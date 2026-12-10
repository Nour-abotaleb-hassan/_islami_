import 'package:flutter/material.dart';

import '../../core/app_assets.dart';
import '../../core/app_colors.dart';

class AppBackground extends StatelessWidget {
  const AppBackground({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Image.asset(AppAssets.homeBackground, fit: BoxFit.cover),
        const ColoredBox(color: Color(0x990E0E0E)),
        DefaultTextStyle(
          style: const TextStyle(color: AppColors.text),
          child: child,
        ),
      ],
    );
  }
}
