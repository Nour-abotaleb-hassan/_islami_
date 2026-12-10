import 'package:flutter/services.dart';
import 'package:islami/core/app_assets.dart';
import 'package:islami/model/hadeth.dart';

class HadithRepository {
  const HadithRepository._();

  static Future<List<HadithEntry>> loadAll() async {
    final entries = await Future.wait(
      AppAssets.hadithTexts.map((path) async {
        final contents = (await rootBundle.loadString(path)).trim();
        final lines = contents.split('\n');
        return HadithEntry(
          title: lines.first.trim(),
          text: lines.skip(1).join('\n').trim(),
        );
      }),
    );
    return entries;
  }
}
