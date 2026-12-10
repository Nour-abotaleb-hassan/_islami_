import 'package:flutter/material.dart';
import 'package:islami/core/app_colors.dart';
import 'package:islami/core/app_styles.dart';
import 'package:islami/ui/screens/splash/onboarding_slide.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key, required this.slide});

  final OnboardingSlide slide;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Column(
        children: [
          Expanded(
            child: Image.asset(
              slide.artwork,
              fit: BoxFit.contain,
              semanticLabel: slide.title,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            slide.title,
            textAlign: TextAlign.center,
            style: AppTextStyles.title,
          ),
          if (slide.description.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              slide.description,
              textAlign: TextAlign.center,
              style: AppTextStyles.body.copyWith(
                color: AppColors.textPrimary.withOpacity(0.9),
              ),
            ),
          ],
          const SizedBox(height: 12),
        ],
      ),
    );
  }
}
