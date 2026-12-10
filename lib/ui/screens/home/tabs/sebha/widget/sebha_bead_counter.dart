import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:islami/core/app_assets.dart';
import 'package:islami/core/app_colors.dart';
import 'package:islami/core/app_strings.dart';
import 'package:islami/core/app_styles.dart';

class SebhaBeadCounter extends StatelessWidget {
  const SebhaBeadCounter({
    super.key,
    required this.phrase,
    required this.count,
    required this.turns,
    required this.onTap,
  });

  final String phrase;
  final int count;
  final double turns;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        const beadAspectRatio = 0.768;
        final beadWidth = math.min(
          constraints.maxWidth,
          math.max(0.0, (constraints.maxHeight - 60) * beadAspectRatio),
        );
        final beadHeight = beadWidth / beadAspectRatio;
        final tasselHeight = math.min(62.0, beadHeight * 0.15);

        return Center(
          child: SizedBox(
            width: beadWidth,
            height: beadHeight + tasselHeight * 0.62,
            child: Stack(
              alignment: Alignment.topCenter,
              children: [
                Image.asset(
                  AppAssets.sebhaTassel,
                  width: beadWidth * 0.28,
                  height: tasselHeight,
                  fit: BoxFit.contain,
                ),
                Positioned(
                  top: tasselHeight * 0.56,
                  left: 0,
                  right: 0,
                  height: beadHeight,
                  child: Semantics(
                    button: true,
                    label: phrase,
                    value: count.toString(),
                    hint: AppStrings.sebhaSemanticsHint,
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: onTap,
                        customBorder: const CircleBorder(),
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            AnimatedRotation(
                              turns: turns,
                              duration: const Duration(milliseconds: 180),
                              curve: Curves.easeOutCubic,
                              child: Image.asset(
                                AppAssets.sebhaBeads,
                                width: beadWidth,
                                height: beadHeight,
                                fit: BoxFit.contain,
                              ),
                            ),
                            SizedBox(
                              width: beadWidth * 0.54,
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    phrase,
                                    textAlign: TextAlign.center,
                                    textDirection: TextDirection.rtl,
                                    maxLines: 4,
                                    overflow: TextOverflow.ellipsis,
                                    style: AppTextStyles.body.copyWith(
                                      color: AppColors.textPrimary,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    count.toString(),
                                    style: AppTextStyles.title,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
