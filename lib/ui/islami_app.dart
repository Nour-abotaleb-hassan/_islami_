import 'package:flutter/material.dart';
import 'package:islami/core/app_routes.dart';
import 'package:islami/core/app_strings.dart';
import 'package:islami/core/app_theme.dart';
import 'package:islami/ui/screens/home/home_screen.dart';
import 'package:islami/ui/screens/splash/onboarding_screen.dart';

class IslamiApp extends StatelessWidget {
  const IslamiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppStrings.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      initialRoute: AppRoutes.onboarding,
      routes: {
        AppRoutes.onboarding: (_) => const OnboardingScreen(),
        AppRoutes.home: (_) => const HomeScreen(),
      },
    );
  }
}
