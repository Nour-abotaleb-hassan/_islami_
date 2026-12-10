import 'package:flutter/services.dart';
import 'package:islami/core/app_assets.dart';
import 'package:islami/core/app_strings.dart';
import 'package:islami/model/sura_model.dart';
import 'package:islami/model/verses.dart';

abstract final class QuranResources {
  static Future<List<SuraInfo>> loadSuras() async {
    final source = await rootBundle.loadString(AppAssets.suraIndex);
    final namesBlock = RegExp(
      r'List<String>\s+\w+\s*=\s*\[(.*?)\]\s*;',
      dotAll: true,
    ).firstMatch(source)?.group(1);

    if (namesBlock == null) {
      throw const FormatException(AppStrings.loadingError);
    }

    final names = RegExp(r'"([^"]+)"')
        .allMatches(namesBlock)
        .map((match) => match.group(1)!.trim())
        .toList(growable: false);

    return List<SuraInfo>.generate(
      names.length,
      (index) => SuraInfo(number: index + 1, name: names[index]),
      growable: false,
    );
  }

  static Future<List<Verse>> loadVerses(int suraNumber) async {
    final contents = await rootBundle.loadString(
      AppAssets.suraText(suraNumber),
    );
    final lines = contents
        .split('\n')
        .map((verse) => verse.trim())
        .where((verse) => verse.isNotEmpty)
        .toList(growable: false);
    return List<Verse>.generate(
      lines.length,
      (index) => Verse(number: index + 1, text: lines[index]),
      growable: false,
    );
  }
}
