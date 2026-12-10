import 'package:flutter/material.dart';

import '../../core/app_assets.dart';
import '../../core/app_colors.dart';
import 'hadith_entry.dart';

class HadithDetailScreen extends StatelessWidget {
  const HadithDetailScreen({required this.entry, super.key});

  final HadithEntry entry;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('الحديث رقم ${entry.number}')),
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(AppAssets.hadithBackground, fit: BoxFit.cover),
          const ColoredBox(color: Color(0xB8202020)),
          SingleChildScrollView(
            padding: const EdgeInsets.all(22),
            child: Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: AppColors.surface.withValues(alpha: 0.95),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: AppColors.gold.withValues(alpha: 0.3),
                ),
              ),
              child: Text(
                entry.text,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: AppColors.text,
                  fontSize: 21,
                  height: 2,
                  fontFamily: 'Amiri',
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
