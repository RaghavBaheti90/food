import 'package:flutter/foundation.dart';
import '../core/models.dart';

class FavoritesState extends ChangeNotifier {
  final Data data;
  late final Set<String> _ids;
  FavoritesState(this.data) {
    _ids = {...data.favorites};
  }
  bool isFav(String dishId) => _ids.contains(dishId);
  void toggle(String dishId) {
    if (_ids.contains(dishId)) {
      _ids.remove(dishId);
    } else {
      _ids.add(dishId);
    }
    notifyListeners();
  }

  List<Dish> get dishes => _ids.map((id) => data.dishes[id]!).toList();
}
