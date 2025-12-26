// features/dashboard/data/models/transaction_model.dart

enum TransactionType { income, expense }

class Transaction {
  final String id;
  final String title;
  final String category;
  final double amount;
  final DateTime date;
  final TransactionType transactionType; // Make sure this property exists

  const Transaction({
    required this.id,
    required this.title,
    required this.category,
    required this.amount,
    required this.date,
    required this.transactionType,
  });

  // Optional: Add toJson/fromJson methods if needed
}
