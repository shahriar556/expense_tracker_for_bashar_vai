
import 'package:flutter/material.dart';

class TransactionItem {
  final String title;
  final String category;
  final double amount;
  final DateTime date;
  final bool isIncome;
  final IconData icon;

  TransactionItem({
    required this.title,
    required this.category,
    required this.amount,
    required this.date,
    required this.isIncome,
    required this.icon,
  });
}
