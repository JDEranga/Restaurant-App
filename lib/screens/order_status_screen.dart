import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../models/order.dart';
import '../providers/order_provider.dart';

class OrderStatusScreen extends StatelessWidget {
  final String orderId;

  const OrderStatusScreen({super.key, required this.orderId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Order Status'),
        automaticallyImplyLeading: false, // Prevent going back to checkout
        leading: IconButton(
          icon: const Icon(Icons.home),
          onPressed:
              () => Navigator.of(context).popUntil((route) => route.isFirst),
        ),
      ),
      body: Consumer<OrderProvider>(
        builder: (context, orderProvider, child) {
          final order = orderProvider.orders.firstWhere((o) => o.id == orderId);

          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildStatusAnimation(order.status),
                  const SizedBox(height: 32),
                  Text(
                        order.status.name,
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w900,
                          color: Theme.of(context).primaryColor,
                        ),
                      )
                      .animate(key: ValueKey('${order.status}_text'))
                      .fadeIn()
                      .slideY(begin: 0.2),
                  const SizedBox(height: 8),
                  Text(
                    'Order ID: #${order.id.substring(order.id.length - 4)}',
                    style: const TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                  const SizedBox(height: 48),
                  if (order.status != OrderStatus.completed)
                    OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 32,
                          vertical: 16,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        side: BorderSide(
                          color: Theme.of(context).primaryColor,
                          width: 2,
                        ),
                      ),
                      onPressed: () {
                        orderProvider.advanceStatus(order.id);
                      },
                      child: Text(
                        'Next Status',
                        style: TextStyle(
                          fontSize: 16,
                          color: Theme.of(context).primaryColor,
                        ),
                      ),
                    ).animate().fadeIn(delay: 300.ms),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildStatusAnimation(OrderStatus status) {
    IconData iconData;
    Color iconColor;

    switch (status) {
      case OrderStatus.pending:
        iconData = Icons.access_time_filled_rounded;
        iconColor = Colors.orangeAccent;
        break;
      case OrderStatus.preparing:
        iconData = Icons.soup_kitchen_rounded;
        iconColor = Colors.blueAccent;
        break;
      case OrderStatus.completed:
        iconData = Icons.check_circle_rounded;
        iconColor = Colors.green;
        break;
    }

    return Container(
          width: 150,
          height: 150,
          decoration: BoxDecoration(
            color: iconColor.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(iconData, size: 80, color: iconColor),
        )
        .animate(key: ValueKey('${status}_icon'))
        .scale(duration: 400.ms, curve: Curves.easeOutBack)
        .then()
        .shimmer(duration: 1.seconds);
  }
}
