import 'package:islami/core/app_assets.dart';
import 'package:islami/core/app_strings.dart';

class OnboardingSlide {
  const OnboardingSlide({
    required this.title,
    required this.artwork,
    this.description = '',
  });

  final String title;
  final String description;
  final String artwork;

  static const List<OnboardingSlide> all = [
    OnboardingSlide(
      title: AppStrings.onboardingWelcome,
      artwork: AppAssets.welcomeArt,
    ),
    OnboardingSlide(
      title: AppStrings.onboardingCommunity,
      description: AppStrings.onboardingCommunityBody,
      artwork: AppAssets.mosqueArt,
    ),
    OnboardingSlide(
      title: AppStrings.onboardingQuran,
      description: AppStrings.onboardingQuranBody,
      artwork: AppAssets.quranArt,
    ),
    OnboardingSlide(
      title: AppStrings.onboardingSebha,
      description: AppStrings.onboardingSebhaBody,
      artwork: AppAssets.sebhaArt,
    ),
    OnboardingSlide(
      title: AppStrings.onboardingRadio,
      description: AppStrings.onboardingRadioBody,
      artwork: AppAssets.radioArt,
    ),
  ];
}
