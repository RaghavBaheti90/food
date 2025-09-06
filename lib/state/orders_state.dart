import 'package:flutter/foundation.dart';
import '../core/models.dart';

class OrdersState extends ChangeNotifier {
  final Data _data;
  OrdersState(this._data);

  List<Order> get upcoming => _data.orders;
  List<Order> get history => _data.orderHistory;

  void addPlacedOrder(Order o) {
    _data.orders.add(o);
    notifyListeners();
  }
}
