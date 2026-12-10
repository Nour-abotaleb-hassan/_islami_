import 'package:flutter/material.dart';
import 'package:islami/core/app_size.dart';
import 'package:islami/core/app_colors.dart';
import 'package:islami/core/app_strings.dart';
import 'package:islami/core/app_styles.dart';
import 'package:islami/model/sura_search.dart';
import 'package:islami/model/sura_model.dart';
import 'package:islami/model/quran_resources.dart';
import 'package:islami/providers/most_recent_provider.dart';
import 'package:islami/ui/screens/sura_details_screen/sura_details_screen.dart';
import 'package:islami/ui/screens/home/tabs/quran/widget/recent_suras_panel.dart';
import 'package:islami/ui/screens/home/tabs/quran/widget/sura_picker_sheet.dart';
import 'package:islami/ui/screens/home/tabs/quran/widget/sura_tile.dart';

class QuranTab extends StatefulWidget {
  const QuranTab({super.key});

  @override
  State<QuranTab> createState() => _QuranTabState();
}

class _QuranTabState extends State<QuranTab> {
  final Future<List<SuraInfo>> _surasFuture = QuranResources.loadSuras();
  final TextEditingController _searchController = TextEditingController();
  final MostRecentProvider _recentSuras = MostRecentProvider();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    _recentSuras.dispose();
    super.dispose();
  }

  void _rememberSura(SuraInfo sura) {
    _recentSuras.add(sura);
  }

  void _openSura(SuraInfo sura) {
    _rememberSura(sura);
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => SuraDetailsScreen(sura: sura)),
    );
  }

  Future<void> _addRecentSura(List<SuraInfo> suras) async {
    final selected = await showModalBottomSheet<SuraInfo>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.background,
      builder: (_) => SuraPickerSheet(suras: suras),
    );
    if (selected != null && mounted) _rememberSura(selected);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<SuraInfo>>(
      future: _surasFuture,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return const Center(child: Text(AppStrings.loadingError));
        }
        if (!snapshot.hasData) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.gold),
          );
        }

        final suras = snapshot.data!;
        final filteredSuras = SuraSearch.filter(suras, _query);

        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSize.screenPadding,
                12,
                AppSize.screenPadding,
                0,
              ),
              child: TextField(
                controller: _searchController,
                onChanged: (value) => setState(() => _query = value),
                decoration: const InputDecoration(
                  hintText: AppStrings.searchSuras,
                  prefixIcon: Icon(Icons.search_rounded),
                ),
              ),
            ),
            ListenableBuilder(
              listenable: _recentSuras,
              builder: (context, _) => RecentSurasPanel(
                suras: _recentSuras.suras,
                canAdd: _recentSuras.canAdd,
                onOpen: _openSura,
                onAdd: () => _addRecentSura(suras),
              ),
            ),
            Expanded(
              child: filteredSuras.isEmpty
                  ? Center(
                      child: Text(
                        AppStrings.noSuraMatches,
                        style: AppTextStyles.caption,
                      ),
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(
                        AppSize.screenPadding,
                        0,
                        AppSize.screenPadding,
                        18,
                      ),
                      itemCount: filteredSuras.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 8),
                      itemBuilder: (context, index) => SuraTile(
                        sura: filteredSuras[index],
                        onTap: () => _openSura(filteredSuras[index]),
                      ),
                    ),
            ),
          ],
        );
      },
    );
  }
}
