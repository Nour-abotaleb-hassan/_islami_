import 'package:flutter/material.dart';
import 'package:islami/core/app_colors.dart';
import 'package:islami/model/prayer_time.dart';

class PrayerTimeTile extends StatelessWidget {
  const PrayerTimeTile({
    super.key,
    required this.prayer,
    required this.selected,
  });

  final PrayerTime prayer;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 72,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      decoration: BoxDecoration(
        color: selected
            ? AppColors.background
            : AppColors.background.withOpacity(0.58),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            prayer.name,
            style: TextStyle(
              fontSize: 11,
              color: selected ? AppColors.gold : AppColors.textPrimary,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            prayer.time,
            style: TextStyle(
              fontSize: 18,
              color: selected ? AppColors.gold : AppColors.textPrimary,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            prayer.period,
            style: const TextStyle(fontSize: 11, color: AppColors.textMuted),
          ),
        ],
      ),
    );
  }
}
