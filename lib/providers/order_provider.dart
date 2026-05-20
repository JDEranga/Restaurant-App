import 'package:flutter/foundation.dart';
import '../models/order.dart';

class OrderProvider with ChangeNotifier {
  List<Order> _orders = [];

  List<Order> get orders => [..._orders];

  Order? get currentOrder => _orders.isNotEmpty ? _orders.last : null;

  void addOrder(Order order) {
    _orders.add(order);
    notifyListeners();
  }

  void advanceStatus(String orderId) {
    final orderIndex = _orders.indexWhere((obs) => obs.id == orderId);
    if (orderIndex >= 0) {
      final order = _orders[orderIndex];
      if (order.status != OrderStatus.completed) {
        order.status = order.status.next;
        notifyListeners();
      }
    }
  }
}
