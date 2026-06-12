import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/entities/transaction.dart';
import '../../domain/repositories/finance_repository.dart';

class FinanceRepositoryImpl implements FinanceRepository {
  final FirebaseFirestore _firestore;

  FinanceRepositoryImpl(this._firestore);

  CollectionReference<Map<String, dynamic>> _transactionsRef(
    String userId,
  ) {
    return _firestore
        .collection('users')
        .doc(userId)
        .collection('transactions');
  }

  @override
  Stream<List<FinanceTransaction>> watchTransactions(String userId) {
    return _transactionsRef(userId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map(
                (doc) => FinanceTransaction.fromJson(
                  doc.data(),
                  doc.id,
                ),
              )
              .toList(),
        );
  }

  @override
  Future<void> addTransaction(
    String userId,
    FinanceTransaction tx,
  ) async {
    await _transactionsRef(userId).doc(tx.id).set(tx.toJson());
  }

  @override
  Future<void> deleteTransaction(
    String userId,
    String id,
  ) async {
    await _transactionsRef(userId).doc(id).delete();
  }
}
