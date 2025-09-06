import 'package:flutter/foundation.dart';
import '../core/models.dart';

class FiltersState extends ChangeNotifier {
  final ScreenDef config;
  double? minPrice, maxPrice;
  double? minRating;
  final Set<String> categories = {};
  final Set<String> ingredients = {};

  FiltersState(this.config);

  void setPrice(double? min, double? max) {
    minPrice = min;
    maxPrice = max;
    notifyListeners();
  }

  void setRating(double? rating) {
    minRating = rating;
    notifyListeners();
  }

  void toggleCategory(String id) {
    categories.contains(id) ? categories.remove(id) : categories.add(id);
    notifyListeners();
  }

  void toggleIngredient(String id) {
    ingredients.contains(id) ? ingredients.remove(id) : ingredients.add(id);
    notifyListeners();
  }

  bool applyToDish(Dish d) {
    if (minPrice != null && d.price < minPrice!) return false;
    if (maxPrice != null && d.price > maxPrice!) return false;
    if (minRating != null && d.rating < minRating!) return false;
    if (categories.isNotEmpty && !(d.tags ?? []).any(categories.contains))
      return false;
    return true;
  }
}
