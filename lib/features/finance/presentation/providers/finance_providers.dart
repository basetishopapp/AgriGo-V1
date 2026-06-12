import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get_it/get_it.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../domain/entities/transaction.dart';
import '../../domain/repositories/finance_repository.dart';

final _getIt = GetIt.instance;

final financeStreamProvider = StreamProvider<List<FinanceTransaction>>((ref) {
  final repo = _getIt<FinanceRepository>();
  final user = _getIt<FirebaseAuth>().currentUser;

  if (user == null) return const Stream.empty();

  return repo.watchTransactions(user.uid);
});

final financeActionsProvider = Provider<FinanceActions>((ref) {
  return FinanceActions(_getIt<FinanceRepository>());
});

class FinanceActions {
  final FinanceRepository _repo;

  FinanceActions(this._repo);

  Future<void> addTransaction(String userId, FinanceTransaction tx) async {
    await _repo.addTransaction(userId, tx);
  }

  Future<void> deleteTransaction(String userId, String id) async {
    await _repo.deleteTransaction(userId, id);
  }
}
