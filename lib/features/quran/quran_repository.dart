import 'package:flutter/services.dart';

import 'sura.dart';

abstract final class QuranRepository {
  static Future<List<Sura>> loadSuras() async {
    final source = await rootBundle.loadString('assets/Suras List.txt');
    final firstList = RegExp(
      r'\[(.*?)\]',
      dotAll: true,
    ).firstMatch(source)?.group(1);
    if (firstList == null) {
      throw const FormatException('Could not read the sura names list.');
    }
    final names = RegExp(r"""['"]([^'"]+)['"]""")
        .allMatches(firstList)
        .map((match) => match.group(1)!.trim())
        .where((name) => name.isNotEmpty)
        .toList(growable: false);
    return List<Sura>.generate(
      names.length,
      (index) => Sura(number: index + 1, name: names[index]),
    );
  }

  static Future<List<String>> loadVerses(int number) async {
    final text = await rootBundle.loadString('assets/Suras/$number.txt');
    return text
        .split(RegExp(r'\r?\n'))
        .map((line) => line.trim())
        .where((line) => line.isNotEmpty)
        .toList(growable: false);
  }
}
