
import 'package:flutter/material.dart';

import '../main.dart';



/* ---------------- ABOUT SCREEN ---------------- */

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: cardDecoration(),
            child: const Column(
              children: [
                Icon(
                  Icons.account_balance_wallet_rounded,
                  size: 70,
                  color: Color(0xFF66C2A5),
                ),
                SizedBox(height: 14),
                Text(
                  'Expense Tracker',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 6),
                Text('Version 1.0.0'),
                SizedBox(height: 18),
                Text(
                  'Expense Tracker is a simple offline app to manage your income, expenses and balance easily.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Color(0xFF6B7280)),
                ),
                SizedBox(height: 18),
                Text(
                  'No ads • No login • Offline use',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF66C2A5),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
