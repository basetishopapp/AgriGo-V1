import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/entities/livestock.dart';
import '../../domain/repositories/livestock_repository.dart';

class LivestockRepositoryImpl implements LivestockRepository {
  final FirebaseFirestore _firestore;

  LivestockRepositoryImpl(this._firestore);

  @override
  Stream<List<Livestock>> watchLivestock(String userId) {
    return _firestore
        .collection('users')
        .doc(userId)
        .collection('livestock')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => Livestock.fromJson(doc.data(), doc.id))
          .toList();
    });
  }

  @override
  Future<void> addLivestock(String userId, Livestock animal) async {
    final docRef = _firestore
        .collection('users')
        .doc(userId)
        .collection('livestock')
        .doc();

    final animalWithId = animal.copyWith(id: docRef.id);

    await docRef.set(animalWithId.toJson());
  }

  @override
  Future<void> updateLivestock(
    String userId,
    Livestock animal,
  ) async {
    await _firestore
        .collection('users')
        .doc(userId)
        .collection('livestock')
        .doc(animal.id)
        .update(animal.toJson());
  }

  @override
  Future<void> deleteLivestock(
    String userId,
    String id,
  ) async {
    await _firestore
        .collection('users')
        .doc(userId)
        .collection('livestock')
        .doc(id)
        .delete();
  }
}
