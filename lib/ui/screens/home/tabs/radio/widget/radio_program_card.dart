import 'package:flutter/material.dart';
import 'package:islami/core/app_colors.dart';
import 'package:islami/core/app_styles.dart';

class RadioProgramCard extends StatelessWidget {
  const RadioProgramCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  final String title;
  final String subtitle;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: CircleAvatar(
          backgroundColor: AppColors.gold,
          foregroundColor: AppColors.background,
          child: Icon(icon),
        ),
        title: Text(title, style: AppTextStyles.sectionTitle),
        subtitle: Text(subtitle, style: AppTextStyles.caption),
        trailing: const Icon(
          Icons.play_circle_fill_rounded,
          color: AppColors.gold,
          size: 34,
        ),
      ),
    );
  }
}
