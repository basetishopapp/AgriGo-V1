import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/crop_model.dart';

abstract class CropRemoteDataSource {
  Stream<List<CropModel>> getCrops();
  Future<void> addCrop(CropModel crop);
  Future<void> updateCrop(CropModel crop);
  Future<void> deleteCrop(String id);
}

class CropRemoteDataSourceImpl implements CropRemoteDataSource {
  final FirebaseFirestore _firestore;
  static const String _collection = 'crops';

  CropRemoteDataSourceImpl(this._firestore);

  @override
  Stream<List<CropModel>> getCrops() {
    return _firestore.collection(_collection).snapshots().map((snapshot) {
      return snapshot.docs
          .map((doc) => CropModel.fromJson(doc.data()..['id'] = doc.id))
          .toList();
    });
  }

  @override
  Future<void> addCrop(CropModel crop) async {
    await _firestore.collection(_collection).add(crop.toJson());
  }

  @override
  Future<void> updateCrop(CropModel crop) async {
    await _firestore
        .collection(_collection)
        .doc(crop.id)
        .update(crop.toJson());
  }

  @override
  Future<void> deleteCrop(String id) async {
    await _firestore.collection(_collection).doc(id).delete();
  }
}
