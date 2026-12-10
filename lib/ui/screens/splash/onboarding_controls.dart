import 'package:flutter/material.dart';
import 'package:islami/core/app_colors.dart';
import 'package:islami/core/app_strings.dart';

class OnboardingControls extends StatelessWidget {
  const OnboardingControls({
    super.key,
    required this.currentPage,
    required this.pageCount,
    required this.onBack,
    required this.onNext,
  });

  final int currentPage;
  final int pageCount;
  final VoidCallback? onBack;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final isLastPage = currentPage == pageCount - 1;

    return SizedBox(
      height: 52,
      child: Row(
        children: [
          SizedBox(
            width: 84,
            child: TextButton(
              onPressed: onBack,
              style: TextButton.styleFrom(
                alignment: Alignment.centerLeft,
                padding: EdgeInsets.zero,
                foregroundColor: AppColors.gold,
                disabledForegroundColor: AppColors.textMuted,
              ),
              child: const Text(AppStrings.back),
            ),
          ),
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(pageCount, (index) {
                final selected = currentPage == index;
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  width: selected ? 18 : 7,
                  height: 7,
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  decoration: BoxDecoration(
                    color: selected ? AppColors.gold : AppColors.outline,
                    borderRadius: BorderRadius.circular(20),
                  ),
                );
              }),
            ),
          ),
          SizedBox(
            width: 84,
            child: TextButton(
              onPressed: onNext,
              style: TextButton.styleFrom(
                alignment: Alignment.centerRight,
                padding: EdgeInsets.zero,
                foregroundColor: AppColors.gold,
              ),
              child: Text(isLastPage ? AppStrings.finish : AppStrings.next),
            ),
          ),
        ],
      ),
    );
  }
}
