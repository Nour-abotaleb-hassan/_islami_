import 'package:flutter/material.dart';

import '../../core/app_assets.dart';
import '../../core/app_colors.dart';
import '../../shared/widgets/section_heading.dart';

class RadioScreen extends StatefulWidget {
  const RadioScreen({super.key});

  @override
  State<RadioScreen> createState() => _RadioScreenState();
}

class _RadioScreenState extends State<RadioScreen> {
  int _selectedTab = 0;

  static const _stations = [
    ('إذاعة القرآن الكريم', 'تلاوات وبرامج قرآنية'),
    ('صوت التلاوة', 'قراءة هادئة للقرآن الكريم'),
    ('نور القرآن', 'آيات وتلاوات مختارة'),
  ];

  static const _reciters = [
    ('مشاري العفاسي', 'تلاوات مختارة'),
    ('عبدالرحمن السديس', 'تلاوات من الحرم المكي'),
    ('ماهر المعيقلي', 'تلاوات مختارة'),
  ];

  void _showDemoMessage() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('هذه واجهة عرض فقط، ولا يوجد بث صوتي متصل.'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final entries = _selectedTab == 0 ? _stations : _reciters;
    return Stack(
      fit: StackFit.expand,
      children: [
        Image.asset(AppAssets.radioBackground, fit: BoxFit.cover),
        const ColoredBox(color: Color(0xB8202020)),
        Padding(
          padding: const EdgeInsets.fromLTRB(18, 8, 18, 100),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionHeading(
                'راديو إسلامي',
                subtitle: 'واجهة الراديو للعرض فقط',
              ),
              const SizedBox(height: 18),
              Container(
                padding: const EdgeInsets.all(5),
                decoration: BoxDecoration(
                  color: AppColors.surface.withValues(alpha: 0.88),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    _RadioTab(
                      label: 'إذاعات',
                      selected: _selectedTab == 0,
                      onTap: () => setState(() => _selectedTab = 0),
                    ),
                    _RadioTab(
                      label: 'قراء',
                      selected: _selectedTab == 1,
                      onTap: () => setState(() => _selectedTab = 1),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              Expanded(
                child: ListView.separated(
                  itemCount: entries.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 12),
                  itemBuilder: (context, index) => _RadioCard(
                    title: entries[index].$1,
                    subtitle: entries[index].$2,
                    onPlay: _showDemoMessage,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _RadioTab extends StatelessWidget {
  const _RadioTab({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: FilledButton(
        onPressed: onTap,
        style: FilledButton.styleFrom(
          backgroundColor: selected ? AppColors.gold : Colors.transparent,
          foregroundColor: selected
              ? AppColors.background
              : AppColors.mutedText,
          elevation: 0,
        ),
        child: Text(label),
      ),
    );
  }
}

class _RadioCard extends StatelessWidget {
  const _RadioCard({
    required this.title,
    required this.subtitle,
    required this.onPlay,
  });

  final String title;
  final String subtitle;
  final VoidCallback onPlay;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.surface.withValues(alpha: 0.94),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.gold.withValues(alpha: 0.18)),
      ),
      child: Row(
        children: [
          const CircleAvatar(
            backgroundColor: AppColors.gold,
            foregroundColor: AppColors.background,
            child: Icon(Icons.graphic_eq),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontSize: 16, color: AppColors.text),
                ),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.mutedText,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: onPlay,
            tooltip: 'معاينة واجهة التشغيل',
            icon: const Icon(
              Icons.play_circle_fill,
              color: AppColors.gold,
              size: 34,
            ),
          ),
        ],
      ),
    );
  }
}
