import 'dart:convert';

import 'package:flutter/services.dart';

abstract final class ZikrRepository {
  static Future<List<String>> loadTasbeeh() async {
    final source = await rootBundle.loadString('assets/azkar.json');
    final data = jsonDecode(source) as Map<String, dynamic>;
    final tasbeeh = data['تسابيح'];
    final results = <String>[];
    _collectContent(tasbeeh, results);
    return results
        .where((text) => text.trim().isNotEmpty)
        .toList(growable: false);
  }

  static void _collectContent(Object? value, List<String> results) {
    if (value is List) {
      for (final item in value) {
        _collectContent(item, results);
      }
      return;
    }
    if (value is Map) {
      final content = value['content'];
      if (content is String) {
        results.add(content);
        return;
      }
      for (final item in value.values) {
        _collectContent(item, results);
      }
    }
  }
}
