import 'package:flutter/material.dart';
import 'package:islami/core/app_colors.dart';
import 'package:islami/core/app_strings.dart';
import 'package:islami/model/prayer_time.dart';
import 'package:islami/ui/screens/home/tabs/time/widget/prayer_time_tile.dart';

class PrayerScheduleCard extends StatelessWidget {
  const PrayerScheduleCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.gold,
        borderRadius: BorderRadius.circular(30),
      ),
      padding: const EdgeInsets.all(14),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  AppStrings.prayerDate,
                  style: const TextStyle(
                    color: AppColors.background,
                    fontSize: 12,
                  ),
                ),
              ),
              Column(
                children: [
                  Text(
                    AppStrings.prayerTimesTitle,
                    style: TextStyle(
                      color: AppColors.background.withOpacity(0.72),
                      fontSize: 13,
                    ),
                  ),
                  Text(
                    AppStrings.prayerDay,
                    style: const TextStyle(
                      color: AppColors.background,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              Expanded(
                child: Text(
                  AppStrings.prayerHijriDate,
                  textAlign: TextAlign.end,
                  style: const TextStyle(
                    color: AppColors.background,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          SizedBox(
            height: 104,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: PrayerTime.today.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, index) => PrayerTimeTile(
                prayer: PrayerTime.today[index],
                selected: index == 2,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '${AppStrings.nextPrayer}  ·  02:32',
                style: const TextStyle(
                  color: AppColors.background,
                  fontSize: 13,
                ),
              ),
              const SizedBox(width: 14),
              const Icon(
                Icons.volume_off_rounded,
                color: AppColors.background,
                size: 18,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
