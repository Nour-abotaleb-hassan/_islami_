import 'package:flutter/material.dart';

import '../../core/app_colors.dart';
import 'quran_repository.dart';
import 'sura.dart';

class SuraDetailScreen extends StatelessWidget {
  const SuraDetailScreen({required this.sura, super.key});

  final Sura sura;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(sura.name)),
      body: FutureBuilder<List<String>>(
        future: QuranRepository.loadVerses(sura.number),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(child: Text('تعذر فتح ملف السورة.'));
          }
          if (!snapshot.hasData) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.gold),
            );
          }
          return ListView(
            padding: const EdgeInsets.fromLTRB(22, 12, 22, 32),
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 13,
                ),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: AppColors.gold.withValues(alpha: 0.38),
                  ),
                ),
                child: Text(
                  '${sura.name}  •  ${snapshot.data!.length} آيات',
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: AppColors.gold, fontSize: 18),
                ),
              ),
              const SizedBox(height: 18),
              Text(
                snapshot.data!
                    .asMap()
                    .entries
                    .map((entry) => '${entry.value} ﴿${entry.key + 1}﴾')
                    .join('  '),
                textAlign: TextAlign.center,
                textDirection: TextDirection.rtl,
                style: const TextStyle(
                  fontFamily: 'Amiri',
                  color: AppColors.text,
                  fontSize: 25,
                  height: 2.05,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
