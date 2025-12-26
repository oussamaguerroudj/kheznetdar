import 'package:flutter/material.dart';
import 'package:kheznetdar/app/routes.dart';
import 'package:kheznetdar/shared/styles/app_colors.dart';
import 'package:kheznetdar/shared/styles/app_text_styles.dart';

class TransactionHistoryScreen extends StatefulWidget {
  const TransactionHistoryScreen({super.key});

  @override
  State<TransactionHistoryScreen> createState() =>
      _TransactionHistoryScreenState();
}

class _TransactionHistoryScreenState extends State<TransactionHistoryScreen> {
  final List<Transaction> _transactions = [
    Transaction(
      id: '1',
      title: 'Grocery Store',
      category: 'Food & Groceries',
      amount: -2500,
      date: DateTime.now().subtract(const Duration(hours: 2)),
      type: TransactionType.expense,
    ),
    Transaction(
      id: '2',
      title: 'Salary',
      category: 'Income',
      amount: 45000,
      date: DateTime.now().subtract(const Duration(days: 1)),
      type: TransactionType.income,
    ),
    Transaction(
      id: '3',
      title: 'Electricity Bill',
      category: 'Utilities',
      amount: -1800,
      date: DateTime.now().subtract(const Duration(days: 2)),
      type: TransactionType.expense,
    ),
    Transaction(
      id: '4',
      title: 'Fuel Station',
      category: 'Transportation',
      amount: -1200,
      date: DateTime.now().subtract(const Duration(days: 3)),
      type: TransactionType.expense,
    ),
    Transaction(
      id: '5',
      title: 'Freelance Work',
      category: 'Income',
      amount: 8000,
      date: DateTime.now().subtract(const Duration(days: 5)),
      type: TransactionType.income,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Transaction History'),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: _showFilterDialog,
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _transactions.length,
        itemBuilder: (context, index) {
          final transaction = _transactions[index];
          return _buildTransactionItem(transaction);
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, Routes.addTransaction);
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildTransactionItem(Transaction transaction) {
    final bool isIncome = transaction.type == TransactionType.income;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: isIncome
                ? AppColors.income.withOpacity(0.1)
                : AppColors.expense.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            isIncome ? Icons.arrow_downward : Icons.arrow_upward,
            color: isIncome ? AppColors.income : AppColors.expense,
            size: 20,
          ),
        ),
        title: Text(transaction.title, style: AppTextStyles.bodyMedium),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(transaction.category, style: AppTextStyles.bodySmall),
            Text(
              _formatDate(transaction.date),
              style: AppTextStyles.caption,
            ),
          ],
        ),
        trailing: Text(
          '${isIncome ? '+' : '-'}${transaction.amount.abs()} DZD',
          style: AppTextStyles.bodyMedium.copyWith(
            color: isIncome ? AppColors.income : AppColors.expense,
            fontWeight: FontWeight.w600,
          ),
        ),
        onTap: () {
          Navigator.pushNamed(
            context,
            Routes.transactionDetail,
            arguments: transaction,
          );
        },
      ),
    );
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inDays == 0) {
      return 'Today';
    } else if (difference.inDays == 1) {
      return 'Yesterday';
    } else if (difference.inDays < 7) {
      return '${difference.inDays} days ago';
    } else {
      return '${date.day}/${date.month}/${date.year}';
    }
  }

  void _showFilterDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Filter Transactions'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: const Text('All Transactions'),
              leading: const Icon(Icons.list),
              onTap: () {
                Navigator.pop(context);
                // Apply all filter
              },
            ),
            ListTile(
              title: const Text('Income Only'),
              leading: const Icon(Icons.arrow_downward, color: Colors.green),
              onTap: () {
                Navigator.pop(context);
                // Apply income filter
              },
            ),
            ListTile(
              title: const Text('Expenses Only'),
              leading: const Icon(Icons.arrow_upward, color: Colors.red),
              onTap: () {
                Navigator.pop(context);
                // Apply expense filter
              },
            ),
          ],
        ),
      ),
    );
  }
}

enum TransactionType { income, expense }

class Transaction {
  final String id;
  final String title;
  final String category;
  final double amount;
  final DateTime date;
  final TransactionType type;

  const Transaction({
    required this.id,
    required this.title,
    required this.category,
    required this.amount,
    required this.date,
    required this.type,
  });
}
