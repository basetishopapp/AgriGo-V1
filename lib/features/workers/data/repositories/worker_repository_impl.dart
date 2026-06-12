import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/worker.dart';
import '../../domain/repositories/worker_repository.dart';

class WorkerRepositoryImpl implements WorkerRepository {
  final FirebaseFirestore _firestore;

  WorkerRepositoryImpl(this._firestore);

  @override
  Stream<List<Worker>> watchWorkers(String userId) {
    return _firestore
        .collection('users')
        .doc(userId)
        .collection('workers')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => Worker.fromJson(doc.data(), doc.id))
          .toList();
    });
  }

  @override
  Future<void> addWorker(String userId, Worker worker) async {
    final docRef = _firestore
        .collection('users')
        .doc(userId)
        .collection('workers')
        .doc();
    
    final workerWithId = worker.copyWith(id: docRef.id);
    await docRef.set(workerWithId.toJson());
  }

  @override
  Future<void> updateWorker(String userId, Worker worker) async {
    await _firestore
        .collection('users')
        .doc(userId)
        .collection('workers')
        .doc(worker.id)
        .update(worker.toJson());
  }

  @override
  Future<void> deleteWorker(String userId, String id) async {
    await _firestore
        .collection('users')
        .doc(userId)
        .collection('workers')
        .doc(id)
        .delete();
  }
}
