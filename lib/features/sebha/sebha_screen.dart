import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../core/app_assets.dart';
import '../../core/app_colors.dart';
import '../../shared/widgets/section_heading.dart';
import 'zikr_repository.dart';

class SebhaScreen extends StatefulWidget {
  const SebhaScreen({super.key});

  @override
  State<SebhaScreen> createState() => _SebhaScreenState();
}

class _SebhaScreenState extends State<SebhaScreen> {
  late final Future<List<String>> _azkar = ZikrRepository.loadTasbeeh();
  int _zikrIndex = 0;
  int _count = 0;
  int _totalCount = 0;
  double _turns = 0;

  void _countTap(int listLength) {
    if (listLength == 0) return;
    setState(() {
      _count++;
      _totalCount++;
      _turns += 1 / 33;
      if (_count == 33) {
        _count = 0;
        _zikrIndex = (_zikrIndex + 1) % listLength;
      }
    });
  }

  void _reset() {
    setState(() {
      _count = 0;
      _totalCount = 0;
      _turns = 0;
      _zikrIndex = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<String>>(
      future: _azkar,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return const Center(
            child: Text('تعذر تحميل الأذكار من الملف المحلي.'),
          );
        }
        if (!snapshot.hasData) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.gold),
          );
        }
        final azkar = snapshot.data!;
        final text = azkar.isEmpty
            ? 'سُبْحَانَ اللَّهِ'
            : azkar[_zikrIndex % azkar.length];
        return LayoutBuilder(
          builder: (context, constraints) {
            final diameter = math.min(constraints.maxWidth - 36, 320.0);
            return Padding(
              padding: const EdgeInsets.fromLTRB(18, 8, 18, 100),
              child: Column(
                children: [
                  const SectionHeading(
                    'السبحة',
                    subtitle: 'اضغط على المسبحة للتسبيح',
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'الإجمالي  $_totalCount',
                    style: const TextStyle(color: AppColors.mutedText),
                  ),
                  Expanded(
                    child: Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Image.asset(
                            AppAssets.sebhaHeader,
                            width: 100,
                            height: 66,
                            fit: BoxFit.contain,
                          ),
                          GestureDetector(
                            onTap: () => _countTap(azkar.length),
                            child: Semantics(
                              button: true,
                              label: 'المسبحة، عدد التسبيحات $_count من ٣٣',
                              child: SizedBox(
                                width: diameter,
                                height: diameter,
                                child: Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    AnimatedRotation(
                                      turns: _turns,
                                      duration: const Duration(
                                        milliseconds: 220,
                                      ),
                                      curve: Curves.easeOut,
                                      child: Image.asset(
                                        AppAssets.sebhaBody,
                                        fit: BoxFit.contain,
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 60,
                                      ),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text(
                                            text,
                                            textAlign: TextAlign.center,
                                            maxLines: 4,
                                            overflow: TextOverflow.ellipsis,
                                            style: const TextStyle(
                                              fontFamily: 'Amiri',
                                              color: AppColors.text,
                                              fontSize: 19,
                                              height: 1.6,
                                            ),
                                          ),
                                          const SizedBox(height: 5),
                                          Text(
                                            '$_count / ٣٣',
                                            style: const TextStyle(
                                              color: AppColors.gold,
                                              fontSize: 24,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          OutlinedButton.icon(
                            onPressed: _reset,
                            icon: const Icon(Icons.restart_alt),
                            label: const Text('إعادة التصفير'),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
