import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'hadith_entry.dart';

abstract final class HadithRepository {
  static Future<List<HadithEntry>> loadEntries() async {
    final entries = <HadithEntry>[];
    for (var number = 1; number <= 50; number++) {
      try {
        final text = (await rootBundle.loadString(
          'assets/Hadeeth/h$number.txt',
        )).trim();
        if (text.isNotEmpty) {
          entries.add(HadithEntry(number: number, text: text));
        }
      } on FlutterError {
        // Some numbers are intentionally absent from the supplied collection.
      }
    }
    return entries;
  }
}
