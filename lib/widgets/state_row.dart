import 'package:flutter/material.dart';



class StatRow extends StatelessWidget {
  final String title;
  final double amount;
  final Color color;

  const StatRow({
    super.key,
    required this.title,
    required this.amount,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(backgroundColor: color),
      title: Text(title),
      trailing: Text(
        '৳${amount.toStringAsFixed(2)}',
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
    );
  }
}
