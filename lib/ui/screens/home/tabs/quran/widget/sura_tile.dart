import 'package:flutter/material.dart';
import 'package:islami/core/app_colors.dart';
import 'package:islami/core/app_strings.dart';
import 'package:islami/core/app_styles.dart';
import 'package:islami/model/sura_model.dart';

class SuraTile extends StatelessWidget {
  const SuraTile({super.key, required this.sura, required this.onTap});

  final SuraInfo sura;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        onTap: onTap,
        leading: Container(
          width: 42,
          height: 42,
          decoration: const BoxDecoration(
            color: AppColors.surfaceRaised,
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: Text(
            sura.number.toString(),
            style: const TextStyle(
              color: AppColors.gold,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        title: Text(
          sura.name,
          textDirection: TextDirection.rtl,
          style: AppTextStyles.sectionTitle,
        ),
        subtitle: Text(
          '${AppStrings.suraLabel} ${sura.number}',
          style: AppTextStyles.caption,
        ),
        trailing: const Icon(
          Icons.chevron_right_rounded,
          color: AppColors.gold,
        ),
      ),
    );
  }
}
