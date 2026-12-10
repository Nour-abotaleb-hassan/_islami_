import 'package:flutter/material.dart';
import 'package:islami/core/app_colors.dart';
import 'package:islami/core/app_styles.dart';
import 'package:islami/model/hadeth.dart';

class HadithCard extends StatelessWidget {
  const HadithCard({super.key, required this.hadith, required this.onTap});

  final HadithEntry hadith;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  hadith.title,
                  textDirection: TextDirection.rtl,
                  style: AppTextStyles.sectionTitle,
                ),
              ),
              const Icon(
                Icons.arrow_forward_ios_rounded,
                size: 16,
                color: AppColors.gold,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
