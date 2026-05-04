import 'package:flutter/material.dart';

import '../main.dart';

class EmptyView extends StatelessWidget {
  const EmptyView({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: cardDecoration(),
      child: const Column(
        children: [
          Icon(Icons.receipt_long_rounded, size: 60, color: Color(0xFF9CA3AF)),
          SizedBox(height: 12),
          Text(
            'No transactions yet',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 6),
          Text(
            'Tap Add to create your first transaction',
            textAlign: TextAlign.center,
            style: TextStyle(color: Color(0xFF6B7280)),
          ),
        ],
      ),
    );
  }
}
