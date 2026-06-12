import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/crop.dart';
import '../../domain/repositories/crop_repository.dart';

class CropRepositoryImpl implements CropRepository {
  final FirebaseFirestore _firestore;

  CropRepositoryImpl(this._firestore);

  @override
  Stream<List<Crop>> watchCrops(String userId) {
    return _firestore
        .collection('users')
        .doc(userId)
        .collection('crops')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => Crop.fromJson(doc.data(), doc.id))
          .toList();
    });
  }

  @override
  Future<void> addCrop(String userId, Crop crop) async {
    final docRef = _firestore
        .collection('users')
        .doc(userId)
        .collection('crops')
        .doc();
    
    final cropWithId = crop.copyWith(id: docRef.id);
    await docRef.set(cropWithId.toJson());
  }

  @override
  Future<void> updateCrop(String userId, Crop crop) async {
    await _firestore
        .collection('users')
        .doc(userId)
        .collection('crops')
        .doc(crop.id)
        .update(crop.toJson());
  }

  @override
  Future<void> deleteCrop(String userId, String id) async {
    await _firestore
        .collection('users')
        .doc(userId)
        .collection('crops')
        .doc(id)
        .delete();
  }
}
