import 'package:flutter/material.dart';
import 'package:islami/core/app_colors.dart';
import 'package:islami/core/app_strings.dart';
import 'package:islami/core/app_styles.dart';
import 'package:islami/ui/screens/home/tabs/sebha/sebha_phrases.dart';
import 'package:islami/ui/screens/home/tabs/sebha/widget/sebha_bead_counter.dart';

class SebhaTab extends StatefulWidget {
  const SebhaTab({super.key});

  @override
  State<SebhaTab> createState() => _SebhaTabState();
}

class _SebhaTabState extends State<SebhaTab> {
  int _count = 0;
  int _phraseIndex = 0;
  int _totalCount = 0;

  void _countDhikr() {
    setState(() {
      _totalCount++;
      _count++;
      if (_count == SebhaPhrases.targetCount) {
        _phraseIndex = (_phraseIndex + 1) % SebhaPhrases.all.length;
        _count = 0;
      }
    });
  }

  void _reset() {
    setState(() {
      _count = 0;
      _phraseIndex = 0;
      _totalCount = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          const SizedBox(height: 4),
          const Text(
            AppStrings.sebhaTitle,
            textAlign: TextAlign.center,
            style: AppTextStyles.title,
          ),
          Expanded(
            child: SebhaBeadCounter(
              phrase: SebhaPhrases.all[_phraseIndex],
              count: _count,
              turns: _totalCount / SebhaPhrases.targetCount,
              onTap: _countDhikr,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Text(AppStrings.sebhaHint, style: AppTextStyles.caption),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: TextButton.icon(
              onPressed: _reset,
              icon: const Icon(Icons.restart_alt_rounded, size: 19),
              label: const Text(AppStrings.resetCounter),
              style: TextButton.styleFrom(foregroundColor: AppColors.gold),
            ),
          ),
        ],
      ),
    );
  }
}
