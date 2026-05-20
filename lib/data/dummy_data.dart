import 'package:flutter/material.dart';
import '../models/menu_item.dart';

class DummyData {
  static final List<MenuItem> items = [
    MenuItem(
      id: '1',
      name: 'Classic Cheeseburger',
      price: 12.99,
      category: 'Burgers',
      icon: Icons.fastfood_rounded,
      color: Colors.orange,
    ),
    MenuItem(
      id: '2',
      name: 'Margherita Pizza',
      price: 14.50,
      category: 'Pizza',
      icon: Icons.local_pizza_rounded,
      color: Colors.redAccent,
    ),
    MenuItem(
      id: '3',
      name: 'Caesar Salad',
      price: 8.99,
      category: 'Salads',
      icon: Icons.eco_rounded,
      color: Colors.green,
    ),
    MenuItem(
      id: '4',
      name: 'Grilled Salmon',
      price: 18.00,
      category: 'Mains',
      icon: Icons.set_meal_rounded,
      color: Colors.blueAccent,
    ),
    MenuItem(
      id: '5',
      name: 'French Fries',
      price: 4.50,
      category: 'Sides',
      icon: Icons.food_bank_rounded,
      color: Colors.amber,
    ),
    MenuItem(
      id: '6',
      name: 'Chocolate Lava Cake',
      price: 7.50,
      category: 'Desserts',
      icon: Icons.cake_rounded,
      color: Colors.brown,
    ),
    MenuItem(
      id: '7',
      name: 'Iced Lemon Tea',
      price: 3.50,
      category: 'Drinks',
      icon: Icons.emoji_food_beverage_rounded,
      color: Colors.orangeAccent,
    ),
    MenuItem(
      id: '8',
      name: 'BBQ Bacon Burger',
      price: 14.99,
      category: 'Burgers',
      icon: Icons.fastfood_rounded,
      color: Colors.orange,
    ),
    MenuItem(
      id: '9',
      name: 'Pepperoni Pizza',
      price: 15.50,
      category: 'Pizza',
      icon: Icons.local_pizza_rounded,
      color: Colors.redAccent,
    ),
    MenuItem(
      id: '10',
      name: 'Greek Salad',
      price: 9.50,
      category: 'Salads',
      icon: Icons.eco_rounded,
      color: Colors.green,
    ),
    MenuItem(
      id: '11',
      name: 'Steak Frites',
      price: 22.00,
      category: 'Mains',
      icon: Icons.restaurant_rounded,
      color: Colors.brown,
    ),
    MenuItem(
      id: '12',
      name: 'Onion Rings',
      price: 5.50,
      category: 'Sides',
      icon: Icons.food_bank_rounded,
      color: Colors.amber,
    ),
    MenuItem(
      id: '13',
      name: 'Ice Cream Sundae',
      price: 6.00,
      category: 'Desserts',
      icon: Icons.icecream_rounded,
      color: Colors.pinkAccent,
    ),
    MenuItem(
      id: '14',
      name: 'Fresh Orange Juice',
      price: 4.00,
      category: 'Drinks',
      icon: Icons.local_drink_rounded,
      color: Colors.orangeAccent,
    ),
  ];

  static List<String> get categories {
    return items.map((e) => e.category).toSet().toList();
  }
}
