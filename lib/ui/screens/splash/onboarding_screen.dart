import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:islami/core/app_assets.dart';
import 'package:islami/core/app_colors.dart';
import 'package:islami/core/app_routes.dart';
import 'package:islami/ui/screens/splash/onboarding_slide.dart';
import 'package:islami/ui/screens/splash/onboarding_controls.dart';
import 'package:islami/ui/screens/splash/onboarding_page.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  late final PageController _controller;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _controller = PageController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _showPreviousPage() {
    _controller.previousPage(
      duration: const Duration(milliseconds: 260),
      curve: Curves.easeOutCubic,
    );
  }

  void _showNextPage() {
    if (_currentPage == OnboardingSlide.all.length - 1) {
      Navigator.of(context).pushReplacementNamed(AppRoutes.home);
      return;
    }
    _controller.nextPage(
      duration: const Duration(milliseconds: 260),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final logoHeight = math.min(constraints.maxHeight * 0.18, 118.0);
            final logoWidth = math.min(constraints.maxWidth * 0.64, 250.0);

            return Padding(
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 12),
              child: Column(
                children: [
                  SizedBox(
                    height: logoHeight,
                    child: Center(
                      child: Image.asset(
                        AppAssets.brandLogo,
                        width: logoWidth,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Expanded(
                    child: PageView.builder(
                      controller: _controller,
                      itemCount: OnboardingSlide.all.length,
                      onPageChanged: (value) =>
                          setState(() => _currentPage = value),
                      itemBuilder: (context, index) =>
                          OnboardingPage(slide: OnboardingSlide.all[index]),
                    ),
                  ),
                  const SizedBox(height: 12),
                  OnboardingControls(
                    currentPage: _currentPage,
                    pageCount: OnboardingSlide.all.length,
                    onBack: _currentPage == 0 ? null : _showPreviousPage,
                    onNext: _showNextPage,
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
