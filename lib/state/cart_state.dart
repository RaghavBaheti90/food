import 'package:flutter/foundation.dart';
import '../core/models.dart';
import '../core/price.dart';

class CartLine {
  final Dish dish;
  final int qty;
  final Map<String, dynamic>? options;
  CartLine(this.dish, this.qty, {this.options});
}

class CartState extends ChangeNotifier {
  final Pricing pricing;
  final List<CartLine> _lines = [];
  String? appliedCode;

  CartState(this.pricing);

  List<CartLine> get lines => List.unmodifiable(_lines);

  void add(Dish dish, int qty, {Map<String, dynamic>? options}) {
    final idx = _lines.indexWhere(
      (l) => l.dish.id == dish.id && mapEquals(l.options, options),
    );
    if (idx >= 0) {
      _lines[idx] = CartLine(
        _lines[idx].dish,
        _lines[idx].qty + qty,
        options: options,
      );
    } else {
      _lines.add(CartLine(dish, qty, options: options));
    }
    notifyListeners();
  }

  void updateQty(int index, int qty) {
    if (qty <= 0) {
      _lines.removeAt(index);
    } else {
      _lines[index] = CartLine(
        _lines[index].dish,
        qty,
        options: _lines[index].options,
      );
    }
    notifyListeners();
  }

  void removeAt(int index) {
    _lines.removeAt(index);
    notifyListeners();
  }

  void clear() {
    _lines.clear();
    appliedCode = null;
    notifyListeners();
  }

  double get subtotal => _lines.fold(0.0, (s, l) => s + l.dish.price * l.qty);

  double get discount {
    if (appliedCode == null) return 0.0;
    final disc = pricing.discounts.firstWhere(
      (d) => d.code.toUpperCase() == appliedCode!.toUpperCase(),
      orElse: () => Discount(code: '', type: 'percent', value: 0),
    );
    if (disc.code.isEmpty) return 0.0;
    if (disc.type == 'percent') return subtotal * disc.value / 100.0;
    return disc.value;
  }

  double get serviceFee => pricing.serviceFee;

  double get delivery => pricing.deliveryBase;

  double get tax =>
      computeTax(subtotal - discount + serviceFee + delivery, pricing.taxRate);

  double get total => subtotal - discount + serviceFee + delivery + tax;

  bool applyCoupon(String code) {
    final ok = pricing.discounts.any(
      (d) => d.code.toUpperCase() == code.toUpperCase(),
    );
    if (ok) {
      appliedCode = code;
      notifyListeners();
    }
    return ok;
  }
}
