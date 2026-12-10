import 'package:flutter/foundation.dart';
import 'package:islami/model/recent_suras.dart';
import 'package:islami/model/sura_model.dart';

class MostRecentProvider extends ChangeNotifier {
  final RecentSuras _recentSuras = RecentSuras();

  List<SuraInfo> get suras => _recentSuras.items;

  bool get canAdd => _recentSuras.canAdd;

  void add(SuraInfo sura) {
    _recentSuras.add(sura);
    notifyListeners();
  }
}
