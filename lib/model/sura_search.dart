import 'package:islami/model/sura_model.dart';

abstract final class SuraSearch {
  static List<SuraInfo> filter(List<SuraInfo> suras, String query) {
    final normalizedQuery = query.trim();
    if (normalizedQuery.isEmpty) return suras;
    return suras
        .where((sura) => sura.name.contains(normalizedQuery))
        .toList(growable: false);
  }
}
