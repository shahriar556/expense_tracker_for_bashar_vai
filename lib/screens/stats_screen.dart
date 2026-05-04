import 'package:flutter/material.dart';

import '../main.dart';
import '../widgets/balance_card.dart';
import '../widgets/state_row.dart';




/* ---------------- STATS SCREEN ---------------- */

class StatsScreen extends StatelessWidget {
  final double income;
  final double expense;
  final double balance;

  const StatsScreen({
    super.key,
    required this.income,
    required this.expense,
    required this.balance,
  });

  @override
  Widget build(BuildContext context) {
    final total = income + expense;
    final expensePercent = total == 0 ? 0 : (expense / total * 100);

    return Scaffold(
      appBar: AppBar(title: const Text('Statistics')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          BalanceCard(balance: balance),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: cardDecoration(),
            child: Column(
              children: [
                const Text(
                  'Monthly Overview',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 24),
                Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      width: 160,
                      height: 160,
                      child: CircularProgressIndicator(
                        value: expensePercent / 100,
                        strokeWidth: 18,
                        backgroundColor: const Color(0xFFDCFCE7),
                        color: const Color(0xFFEF4444),
                      ),
                    ),
                    Column(
                      children: [
                        Text(
                          '${expensePercent.toStringAsFixed(0)}%',
                          style: const TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Text('Expense'),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                StatRow(
                  title: 'Income',
                  amount: income,
                  color: const Color(0xFF22C55E),
                ),
                StatRow(
                  title: 'Expense',
                  amount: expense,
                  color: const Color(0xFFEF4444),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
