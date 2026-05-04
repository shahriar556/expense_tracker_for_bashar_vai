import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'models/transaction_model.dart';
import 'screens/about_screen.dart';
import 'screens/category_screen.dart';
import 'screens/home_screen.dart';
import 'screens/splash_screen.dart';
import 'screens/stats_screen.dart';
import 'widgets/balance_card.dart';
import 'widgets/state_row.dart';

void main() {
  runApp(const ExpenseTrackerApp());
}

class ExpenseTrackerApp extends StatelessWidget {
  const ExpenseTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Expense Tracker',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',
        scaffoldBackgroundColor: const Color(0xFFF6F8FC),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF66C2A5),
          primary: const Color(0xFF66C2A5),
        ),
      ),
      home: const SplashScreen(),
    );
  }
}




/* ---------------- MAIN SCREEN ---------------- */

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _index = 0;

  final List<TransactionItem> _transactions = [
    TransactionItem(
      title: 'Salary',
      category: 'Income',
      amount: 25000,
      date: DateTime.now(),
      isIncome: true,
      icon: Icons.payments_rounded,
    ),
    TransactionItem(
      title: 'Food',
      category: 'Expense',
      amount: 350,
      date: DateTime.now(),
      isIncome: false,
      icon: Icons.restaurant_rounded,
    ),
    TransactionItem(
      title: 'Transport',
      category: 'Expense',
      amount: 120,
      date: DateTime.now(),
      isIncome: false,
      icon: Icons.directions_bus_rounded,
    ),
  ];

  double get totalIncome => _transactions
      .where((e) => e.isIncome)
      .fold(0, (sum, e) => sum + e.amount);

  double get totalExpense => _transactions
      .where((e) => !e.isIncome)
      .fold(0, (sum, e) => sum + e.amount);

  double get balance => totalIncome - totalExpense;

  void _addTransaction(TransactionItem item) {
    setState(() {
      _transactions.insert(0, item);
    });
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeScreen(
        transactions: _transactions,
        income: totalIncome,
        expense: totalExpense,
        balance: balance,
        onAdd: _addTransaction,
      ),
      StatsScreen(income: totalIncome, expense: totalExpense, balance: balance),
      const CategoryScreen(),
      const AboutScreen(),
    ];

    return Scaffold(
      body: pages[_index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (value) {
          setState(() => _index = value);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.pie_chart_outline),
            selectedIcon: Icon(Icons.pie_chart_rounded),
            label: 'Stats',
          ),
          NavigationDestination(
            icon: Icon(Icons.category_outlined),
            selectedIcon: Icon(Icons.category_rounded),
            label: 'Category',
          ),
          NavigationDestination(
            icon: Icon(Icons.info_outline),
            selectedIcon: Icon(Icons.info_rounded),
            label: 'About',
          ),
        ],
      ),
    );
  }
}





/* ---------------- STYLE ---------------- */

BoxDecoration cardDecoration() {
  return BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(20),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withValues(alpha: 0.04),
        blurRadius: 12,
        offset: const Offset(0, 4),
      ),
    ],
  );
}
