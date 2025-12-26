enum TransactionType { income, expense }

class Transaction {
  final String id;
  final String title;
  final String category;
  final double amount;
  final DateTime date;
  final TransactionType transactionType;

  const Transaction({
    required this.id,
    required this.title,
    required this.category,
    required this.amount,
    required this.date,
    required this.transactionType,
  });

  // Helper method to check if it's income
  bool get isIncome => transactionType == TransactionType.income;
}
