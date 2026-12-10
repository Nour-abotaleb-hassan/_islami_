import 'package:flutter/material.dart';
import 'package:islami/core/app_colors.dart';
import 'package:islami/core/app_strings.dart';
import 'package:islami/core/app_styles.dart';
import 'package:islami/model/sura_model.dart';
import 'package:islami/model/quran_resources.dart';
import 'package:islami/model/verses.dart';

class SuraDetailsScreen extends StatelessWidget {
  const SuraDetailsScreen({super.key, required this.sura});

  final SuraInfo sura;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(sura.name, textDirection: TextDirection.rtl)),
      body: FutureBuilder<List<Verse>>(
        future: QuranResources.loadVerses(sura.number),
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
            padding: const EdgeInsets.all(22),
            itemCount: snapshot.data!.length,
            separatorBuilder: (_, __) => const SizedBox(height: 18),
            itemBuilder: (context, index) => Directionality(
              textDirection: TextDirection.rtl,
              child: Text(
                snapshot.data![index].text,
                textAlign: TextAlign.center,
                style: AppTextStyles.arabicVerse,
              ),
            ),
          );
        },
      ),
    );
  }
}
