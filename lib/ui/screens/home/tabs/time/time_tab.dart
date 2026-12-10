import 'package:flutter/material.dart';
import 'package:islami/core/app_assets.dart';
import 'package:islami/core/app_strings.dart';
import 'package:islami/core/app_styles.dart';
import 'package:islami/ui/screens/home/tabs/time/widget/azkar_shortcut_card.dart';
import 'package:islami/ui/screens/home/tabs/time/widget/prayer_schedule_card.dart';

class TimeTab extends StatelessWidget {
  const TimeTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(18, 8, 18, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const PrayerScheduleCard(),
          const SizedBox(height: 20),
          const Text(AppStrings.azkarTitle, style: AppTextStyles.sectionTitle),
          const SizedBox(height: 12),
          SizedBox(
            height: 210,
            child: Row(
              children: [
                Expanded(
                  child: AzkarShortcutCard(
                    title: AppStrings.eveningAzkar,
                    artwork: AppAssets.azkarEveningArt,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: AzkarShortcutCard(
                    title: AppStrings.morningAzkar,
                    artwork: AppAssets.azkarMorningArt,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
