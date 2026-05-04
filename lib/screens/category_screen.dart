import 'package:flutter/material.dart';

import '../main.dart';


/* ---------------- CATEGORY SCREEN ---------------- */

class CategoryScreen extends StatelessWidget {
  const CategoryScreen({super.key});

  final List<Map<String, dynamic>> categories = const [
    {'name': 'Food', 'icon': Icons.restaurant_rounded},
    {'name': 'Transport', 'icon': Icons.directions_bus_rounded},
    {'name': 'Shopping', 'icon': Icons.shopping_bag_rounded},
    {'name': 'Bills', 'icon': Icons.receipt_long_rounded},
    {'name': 'Health', 'icon': Icons.health_and_safety_rounded},
    {'name': 'Education', 'icon': Icons.school_rounded},
    {'name': 'Salary', 'icon': Icons.payments_rounded},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Categories')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ...categories.map(
            (e) => Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(14),
              decoration: cardDecoration(),
              child: Row(
                children: [
                  CircleAvatar(
                    backgroundColor: const Color(0xFFEFFAF6),
                    child: Icon(e['icon'], color: const Color(0xFF66C2A5)),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Text(
                      e['name'],
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.edit_outlined),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
