import 'package:flutter/material.dart';

import '../../core/app_colors.dart';
import '../../shared/widgets/section_heading.dart';
import 'quran_repository.dart';
import 'sura.dart';
import 'sura_detail_screen.dart';

class QuranScreen extends StatefulWidget {
  const QuranScreen({super.key});

  @override
  State<QuranScreen> createState() => _QuranScreenState();
}

class _QuranScreenState extends State<QuranScreen> {
  late final Future<List<Sura>> _suras = QuranRepository.loadSuras();
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Sura>>(
      future: _suras,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return _LoadMessage(message: 'تعذر تحميل قائمة السور.');
        }
        if (!snapshot.hasData) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.gold),
          );
        }
        final filtered = snapshot.data!
            .where(
              (sura) =>
                  sura.name.toLowerCase().contains(_query.trim().toLowerCase()),
            )
            .toList(growable: false);
        return Padding(
          padding: const EdgeInsets.fromLTRB(18, 4, 18, 100),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionHeading(
                'القرآن الكريم',
                subtitle: 'السور من الملفات المحلية',
              ),
              const SizedBox(height: 14),
              TextField(
                controller: _searchController,
                onChanged: (value) => setState(() => _query = value),
                decoration: const InputDecoration(
                  hintText: 'ابحث باسم السورة',
                  prefixIcon: Icon(Icons.search),
                ),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: filtered.isEmpty
                    ? const _LoadMessage(message: 'لا توجد سورة بهذا الاسم.')
                    : ListView.separated(
                        itemCount: filtered.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 9),
                        itemBuilder: (context, index) => _SuraTile(
                          sura: filtered[index],
                          onTap: () => Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) =>
                                  SuraDetailScreen(sura: filtered[index]),
                            ),
                          ),
                        ),
                      ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _SuraTile extends StatelessWidget {
  const _SuraTile({required this.sura, required this.onTap});

  final Sura sura;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface.withValues(alpha: 0.93),
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
          child: Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: AppColors.gold.withValues(alpha: 0.15),
                child: Text(
                  '${sura.number}',
                  style: const TextStyle(color: AppColors.gold),
                ),
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Text(sura.name, style: const TextStyle(fontSize: 17)),
              ),
              const Icon(Icons.chevron_left, color: AppColors.gold),
            ],
          ),
        ),
      ),
    );
  }
}

class _LoadMessage extends StatelessWidget {
  const _LoadMessage({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) => Center(
    child: Text(message, style: const TextStyle(color: AppColors.mutedText)),
  );
}
