import 'cart_item.dart';

enum OrderStatus { pending, preparing, completed }

extension OrderStatusExtension on OrderStatus {
  String get name {
    switch (this) {
      case OrderStatus.pending:
        return 'Pending';
      case OrderStatus.preparing:
        return 'Preparing';
      case OrderStatus.completed:
        return 'Completed';
    }
  }

  OrderStatus get next {
    switch (this) {
      case OrderStatus.pending:
        return OrderStatus.preparing;
      case OrderStatus.preparing:
        return OrderStatus.completed;
      case OrderStatus.completed:
        return OrderStatus.completed;
    }
  }
}

class Order {
  final String id;
  final String customerName;
  final String phoneNumber;
  final List<CartItem> items;
  final double totalAmount;
  OrderStatus status;
  final DateTime createdAt;

  Order({
    required this.id,
    required this.customerName,
    required this.phoneNumber,
    required this.items,
    required this.totalAmount,
    this.status = OrderStatus.pending,
    required this.createdAt,
  });
}
