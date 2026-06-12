import '../entities/transaction.dart';

abstract class FinanceRepository {
  Stream<List<FinanceTransaction>> watchTransactions(String userId);

  Future<void> addTransaction(String userId, FinanceTransaction tx);

  Future<void> deleteTransaction(String userId, String id);
}