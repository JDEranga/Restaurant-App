import 'package:flutter/material.dart';

class MenuItem {
  final String id;
  final String name;
  final double price;
  final String category;
  final IconData icon;
  final Color color;

  MenuItem({
    required this.id,
    required this.name,
    required this.price,
    required this.category,
    required this.icon,
    required this.color,
  });
}
