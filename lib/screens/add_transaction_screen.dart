
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../main.dart';
import '../models/transaction_model.dart';
import '../widgets/choice_button.dart';




/* ---------------- ADD TRANSACTION ---------------- */

class AddTransactionScreen extends StatefulWidget {
  const AddTransactionScreen({super.key});

  @override
  State<AddTransactionScreen> createState() => _AddTransactionScreenState();
}

class _AddTransactionScreenState extends State<AddTransactionScreen> {
  final _amountController = TextEditingController();
  final _noteController = TextEditingController();

  bool _isIncome = false;
  String _category = 'Food';
  DateTime _date = DateTime.now();

  final List<String> _expenseCategories = [
    'Food',
    'Transport',
    'Shopping',
    'Bills',
    'Health',
    'Education',
    'Other',
  ];

  final List<String> _incomeCategories = [
    'Salary',
    'Business',
    'Gift',
    'Bonus',
    'Other',
  ];

  List<String> get _categories =>
      _isIncome ? _incomeCategories : _expenseCategories;

  IconData _getIcon(String category) {
    switch (category) {
      case 'Food':
        return Icons.restaurant_rounded;
      case 'Transport':
        return Icons.directions_bus_rounded;
      case 'Shopping':
        return Icons.shopping_bag_rounded;
      case 'Bills':
        return Icons.receipt_long_rounded;
      case 'Health':
        return Icons.health_and_safety_rounded;
      case 'Education':
        return Icons.school_rounded;
      case 'Salary':
        return Icons.payments_rounded;
      case 'Business':
        return Icons.business_center_rounded;
      case 'Gift':
        return Icons.card_giftcard_rounded;
      case 'Bonus':
        return Icons.stars_rounded;
      default:
        return Icons.category_rounded;
    }
  }

  void _save() {
    final amount = double.tryParse(_amountController.text.trim());

    if (amount == null || amount <= 0) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Enter valid amount')));
      return;
    }

    final item = TransactionItem(
      title: _noteController.text.trim().isEmpty
          ? _category
          : _noteController.text.trim(),
      category: _category,
      amount: amount,
      date: _date,
      isIncome: _isIncome,
      icon: _getIcon(_category),
    );

    Navigator.pop(context, item);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Transaction')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: cardDecoration(),
            child: TextField(
              controller: _amountController,
              keyboardType: TextInputType.number,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 34, fontWeight: FontWeight.bold),
              decoration: const InputDecoration(
                prefixText: '৳ ',
                hintText: '0',
                border: InputBorder.none,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Row(
              children: [
                Expanded(
                  child: ChoiceButton(
                    title: 'Expense',
                    selected: !_isIncome,
                    color: const Color(0xFFEF4444),
                    onTap: () {
                      setState(() {
                        _isIncome = false;
                        _category = _expenseCategories.first;
                      });
                    },
                  ),
                ),
                Expanded(
                  child: ChoiceButton(
                    title: 'Income',
                    selected: _isIncome,
                    color: const Color(0xFF22C55E),
                    onTap: () {
                      setState(() {
                        _isIncome = true;
                        _category = _incomeCategories.first;
                      });
                    },
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _FieldBox(
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: _category,
                isExpanded: true,
                items: _categories
                    .map(
                      (e) => DropdownMenuItem(
                        value: e,
                        child: Row(
                          children: [
                            Icon(_getIcon(e), size: 22),
                            const SizedBox(width: 10),
                            Text(e),
                          ],
                        ),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  if (value == null) return;
                  setState(() => _category = value);
                },
              ),
            ),
          ),
          const SizedBox(height: 16),
          _FieldBox(
            child: TextField(
              controller: _noteController,
              decoration: const InputDecoration(
                border: InputBorder.none,
                hintText: 'Note optional',
                prefixIcon: Icon(Icons.note_alt_outlined),
              ),
            ),
          ),
          const SizedBox(height: 16),
          _FieldBox(
            child: ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.calendar_month_rounded),
              title: Text(DateFormat('dd MMM yyyy').format(_date)),
              trailing: const Icon(Icons.keyboard_arrow_down_rounded),
              onTap: () async {
                final selected = await showDatePicker(
                  context: context,
                  firstDate: DateTime(2020),
                  lastDate: DateTime(2100),
                  initialDate: _date,
                );

                if (selected != null) {
                  setState(() => _date = selected);
                }
              },
            ),
          ),
          const SizedBox(height: 24),
          SizedBox(
            height: 54,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF66C2A5),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
              onPressed: _save,
              child: const Text(
                'Save Transaction',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }
}



class _FieldBox extends StatelessWidget {
  final Widget child;

  const _FieldBox({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: cardDecoration(),
      child: child,
    );
  }
}
