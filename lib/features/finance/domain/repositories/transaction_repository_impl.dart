import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/transaction.dart';
import '../../domain/repositories/finance_repository.dart';

class FinanceRepositoryImpl implements FinanceRepository {
  final FirebaseFirestore firestore;

  FinanceRepositoryImpl({required this.firestore});

  CollectionReference get _collection => firestore.collection('finance');

  @override
  Stream<List<FinanceTransaction>> watchTransactions(String userId) {
    return _collection
        .doc(userId)
        .collection('transactions')
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        return FinanceTransaction.fromJson(
          doc.data(),
          doc.id,
        );
      }).toList();
    });
  }

  @override
  Future<void> addTransaction(
    String userId,
    FinanceTransaction tx,
  ) async {
    await _collection
        .doc(userId)
        .collection('transactions')
        .doc(tx.id)
        .set(tx.toJson());
  }

  @override
  Future<void> deleteTransaction(
    String userId,
    String id,
  ) async {
    await _collection.doc(userId).collection('transactions').doc(id).delete();
  }
}
