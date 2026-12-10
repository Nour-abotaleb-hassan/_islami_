import 'package:flutter/material.dart';
import 'package:islami/core/app_colors.dart';
import 'package:islami/core/app_strings.dart';
import 'package:islami/model/hadeth.dart';
import 'package:islami/model/hadeth_repository.dart';
import 'package:islami/ui/screens/home/tabs/hadeth/widget/hadith_card.dart';
import 'package:islami/ui/screens/hadeth_details/hadeth_details_screen.dart';

class HadethTab extends StatelessWidget {
  const HadethTab({super.key});

  static final Future<List<HadithEntry>> _hadithFuture =
      HadithRepository.loadAll();

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<HadithEntry>>(
      future: _hadithFuture,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return const Center(child: Text(AppStrings.loadingError));
        }
        if (!snapshot.hasData) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.gold),
          );
        }
        return ListView.separated(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
          itemCount: snapshot.data!.length,
          separatorBuilder: (_, __) => const SizedBox(height: 9),
          itemBuilder: (context, index) {
            final hadith = snapshot.data![index];
            return HadithCard(
              hadith: hadith,
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => HadethDetailsScreen(hadith: hadith),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
