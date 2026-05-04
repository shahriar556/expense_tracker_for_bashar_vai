import 'package:flutter/material.dart';

import '../main.dart';
import '../models/transaction_model.dart';
import '../widgets/balance_card.dart';
import '../widgets/empty_view.dart';
import '../widgets/summary_card.dart';
import '../widgets/transaction_tile.dart';
import 'add_transaction_screen.dart';



/* ---------------- HOME SCREEN ---------------- */

class HomeScreen extends StatelessWidget {
  final List<TransactionItem> transactions;
  final double income;
  final double expense;
  final double balance;
  final Function(TransactionItem) onAdd;

  const HomeScreen({
    super.key,
    required this.transactions,
    required this.income,
    required this.expense,
    required this.balance,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Expense Tracker'),
        centerTitle: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.add_circle_rounded),
            onPressed: () async {
              final item = await Navigator.push<TransactionItem>(
                context,
                MaterialPageRoute(builder: (_) => const AddTransactionScreen()),
              );
              if (item != null) onAdd(item);
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: const Color(0xFF66C2A5),
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Add'),
        onPressed: () async {
          final item = await Navigator.push<TransactionItem>(
            context,
            MaterialPageRoute(builder: (_) => const AddTransactionScreen()),
          );
          if (item != null) onAdd(item);
        },
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            BalanceCard(balance: balance),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: SmallSummaryCard(
                    title: 'Income',
                    amount: income,
                    color: const Color(0xFF22C55E),
                    icon: Icons.arrow_downward_rounded,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: SmallSummaryCard(
                    title: 'Expense',
                    amount: expense,
                    color: const Color(0xFFEF4444),
                    icon: Icons.arrow_upward_rounded,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            const Text(
              'Recent Transactions',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            if (transactions.isEmpty)
              const EmptyView()
            else
              ...transactions.map((e) => TransactionTile(item: e)),
          ],
        ),
      ),
    );
  }
}
