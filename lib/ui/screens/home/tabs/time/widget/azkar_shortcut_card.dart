import 'package:flutter/material.dart';
import 'package:islami/core/app_assets.dart';
import 'package:islami/core/app_colors.dart';
import 'package:islami/core/app_styles.dart';

class AzkarShortcutCard extends StatelessWidget {
  const AzkarShortcutCard({
    super.key,
    required this.title,
    required this.artwork,
  });

  final String title;
  final String artwork;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface.withOpacity(0.72),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.gold, width: 1.2),
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        children: [
          Expanded(
            child: Image.asset(
              artwork,
              fit: BoxFit.contain,
              errorBuilder: (_, __, ___) => const Icon(
                Icons.auto_awesome_rounded,
                size: 54,
                color: AppColors.gold,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(title, textAlign: TextAlign.center, style: AppTextStyles.body),
        ],
      ),
    );
  }
}
