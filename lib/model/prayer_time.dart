import 'package:islami/core/app_strings.dart';

class PrayerTime {
  const PrayerTime({
    required this.name,
    required this.time,
    required this.period,
  });

  final String name;
  final String time;
  final String period;

  static const List<PrayerTime> today = [
    PrayerTime(name: AppStrings.fajr, time: '05:04', period: AppStrings.am),
    PrayerTime(name: AppStrings.dhuhr, time: '01:01', period: AppStrings.pm),
    PrayerTime(name: AppStrings.asr, time: '04:38', period: AppStrings.pm),
    PrayerTime(name: AppStrings.maghrib, time: '07:57', period: AppStrings.pm),
    PrayerTime(name: AppStrings.isha, time: '09:15', period: AppStrings.pm),
  ];
}
