import 'package:flutter/material.dart';

import '../../core/app_colors.dart';
import '../../shared/widgets/section_heading.dart';
import 'hadith_detail_screen.dart';
import 'hadith_entry.dart';
import 'hadith_repository.dart';

class HadithScreen extends StatefulWidget {
  const HadithScreen({super.key});

  @override
  State<HadithScreen> createState() => _HadithScreenState();
}

class _HadithScreenState extends State<HadithScreen> {
  late final Future<List<HadithEntry>> _entries =
      HadithRepository.loadEntries();

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<HadithEntry>>(
      future: _entries,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return const Center(child: Text('تعذر تحميل الأحاديث.'));
        }
        if (!snapshot.hasData) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.gold),
          );
        }
        return ListView(
          padding: const EdgeInsets.fromLTRB(18, 4, 18, 100),
          children: [
            const SectionHeading(
              'الأحاديث النبوية',
              subtitle: 'من مجموعة الملفات المرفقة',
            ),
            const SizedBox(height: 14),
            ...snapshot.data!.map(
              (entry) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: _HadithTile(
                  entry: entry,
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => HadithDetailScreen(entry: entry),
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _HadithTile extends StatelessWidget {
  const _HadithTile({required this.entry, required this.onTap});

  final HadithEntry entry;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface.withValues(alpha: 0.94),
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Row(
            children: [
              CircleAvatar(
                backgroundColor: AppColors.gold.withValues(alpha: 0.15),
                child: Text(
                  '${entry.number}',
                  style: const TextStyle(color: AppColors.gold),
                ),
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Text(
                  entry.text.replaceAll(RegExp(r'\s+'), ' '),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(height: 1.7),
                ),
              ),
              const Icon(Icons.chevron_left, color: AppColors.gold),
            ],
          ),
        ),
      ),
    );
  }
}
