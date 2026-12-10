import 'package:islami/model/sura_model.dart';

class RecentSuras {
  static const int maxItems = 6;

  final List<SuraInfo> _items = [];

  List<SuraInfo> get items => List.unmodifiable(_items);

  bool get canAdd => _items.length < maxItems;

  void add(SuraInfo sura) {
    _items.removeWhere((item) => item.number == sura.number);
    _items.insert(0, sura);
    if (_items.length > maxItems) _items.removeLast();
  }
}
