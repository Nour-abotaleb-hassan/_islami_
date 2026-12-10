import 'package:flutter/material.dart';
import 'package:islami/core/app_colors.dart';
import 'package:islami/core/app_strings.dart';
import 'package:islami/core/app_styles.dart';
import 'package:islami/model/sura_model.dart';

class RecentSurasPanel extends StatelessWidget {
  const RecentSurasPanel({
    super.key,
    required this.suras,
    required this.canAdd,
    required this.onOpen,
    required this.onAdd,
  });

  final List<SuraInfo> suras;
  final bool canAdd;
  final ValueChanged<SuraInfo> onOpen;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Text(
                  AppStrings.recentlyRead,
                  style: AppTextStyles.sectionTitle,
                ),
              ),
              if (canAdd)
                TextButton.icon(
                  onPressed: onAdd,
                  icon: const Icon(Icons.add_rounded, size: 18),
                  label: const Text(AppStrings.addSura),
                  style: TextButton.styleFrom(foregroundColor: AppColors.gold),
                ),
            ],
          ),
          if (suras.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Text(
                AppStrings.emptyRecentSuras,
                style: AppTextStyles.caption,
              ),
            )
          else
            SizedBox(
              height: 84,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: suras.length,
                separatorBuilder: (_, __) => const SizedBox(width: 10),
                itemBuilder: (context, index) {
                  final sura = suras[index];
                  return SizedBox(
                    width: 150,
                    child: Card(
                      child: InkWell(
                        borderRadius: BorderRadius.circular(18),
                        onTap: () => onOpen(sura),
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                sura.name,
                                textDirection: TextDirection.rtl,
                                style: AppTextStyles.sectionTitle,
                              ),
                              const SizedBox(height: 2),
                              Text(
                                '${AppStrings.suraLabel} ${sura.number}',
                                style: AppTextStyles.caption,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}
