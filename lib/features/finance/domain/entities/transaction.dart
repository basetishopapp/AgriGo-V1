enum TransactionType { income, expense }

class FinanceTransaction {
  final String id;
  final String title;
  final double amount;
  final TransactionType type;
  final String category;
  final String? note;
  final DateTime createdAt;

  FinanceTransaction({
    required this.id,
    required this.title,
    required this.amount,
    required this.type,
    required this.category,
    this.note,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'amount': amount,
      'type': type.name,
      'category': category,
      'note': note,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory FinanceTransaction.fromJson(Map<String, dynamic> json, String id) {
    return FinanceTransaction(
      id: id,
      title: json['title'],
      amount: (json['amount'] as num).toDouble(),
      type: json['type'] == 'income'
          ? TransactionType.income
          : TransactionType.expense,
      category: json['category'],
      note: json['note'],
      createdAt: DateTime.parse(json['createdAt']),
    );
  }
}
