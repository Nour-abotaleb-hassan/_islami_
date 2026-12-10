import 'package:flutter/material.dart';

import '../../core/app_assets.dart';
import '../../core/app_colors.dart';
import '../../shared/widgets/section_heading.dart';

class TimeScreen extends StatelessWidget {
  const TimeScreen({super.key});

  static const _prayers = [
    ('الفجر', '04:30 ص', Icons.nights_stay_outlined),
    ('الشروق', '05:55 ص', Icons.wb_twilight_outlined),
    ('الظهر', '12:00 م', Icons.wb_sunny_outlined),
    ('العصر', '03:30 م', Icons.sunny_snowing),
    ('المغرب', '05:50 م', Icons.brightness_4_outlined),
    ('العشاء', '07:10 م', Icons.nightlight_outlined),
  ];

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Image.asset(AppAssets.timeBackground, fit: BoxFit.cover),
        const ColoredBox(color: Color(0xB8202020)),
        Padding(
          padding: const EdgeInsets.fromLTRB(18, 8, 18, 100),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionHeading(
                'مواقيت الصلاة',
                subtitle: 'القاهرة، مصر  •  واجهة عرض فقط',
              ),
              const SizedBox(height: 16),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: AppColors.gold.withValues(alpha: 0.94),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'الصلاة القادمة',
                      style: TextStyle(color: AppColors.background),
                    ),
                    SizedBox(height: 3),
                    Text(
                      'صلاة العشاء',
                      style: TextStyle(
                        color: AppColors.background,
                        fontSize: 24,
                      ),
                    ),
                    SizedBox(height: 3),
                    Text(
                      'المواعيد المعروضة تجريبية',
                      style: TextStyle(color: AppColors.surface),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              const Text(
                'جدول اليوم',
                style: TextStyle(color: AppColors.gold, fontSize: 18),
              ),
              const SizedBox(height: 9),
              Expanded(
                child: ListView.separated(
                  itemCount: _prayers.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    final prayer = _prayers[index];
                    return Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 15,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.surface.withValues(alpha: 0.92),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Row(
                        children: [
                          Icon(prayer.$3, color: AppColors.gold),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              prayer.$1,
                              style: const TextStyle(fontSize: 16),
                            ),
                          ),
                          Text(
                            prayer.$2,
                            style: const TextStyle(
                              color: AppColors.gold,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
