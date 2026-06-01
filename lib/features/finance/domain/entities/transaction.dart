import 'package:freezed_annotation/freezed_annotation.dart';

part 'transaction.freezed.dart';

@freezed
class Transaction with _$Transaction {
  const factory Transaction({
    required String id,
    required String title,
    required double amount,
    required String type, // Income, Expense
    required String category, // Seeds, Feed, Sale, Wages, etc.
    required DateTime date,
    String? notes,
    String? relatedId, // e.g., Livestock or Crop ID
  }) = _Transaction;
}
