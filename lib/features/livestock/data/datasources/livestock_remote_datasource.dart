import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/livestock_model.dart';

abstract class LivestockRemoteDataSource {
  Stream<List<LivestockModel>> getLivestock();
  Future<void> addLivestock(LivestockModel livestock);
  Future<void> updateLivestock(LivestockModel livestock);
  Future<void> deleteLivestock(String id);
}

class LivestockRemoteDataSourceImpl implements LivestockRemoteDataSource {
  final FirebaseFirestore _firestore;
  static const String _collection = 'livestock';

  LivestockRemoteDataSourceImpl(this._firestore);

  @override
  Stream<List<LivestockModel>> getLivestock() {
    return _firestore.collection(_collection).snapshots().map((snapshot) {
      return snapshot.docs
          .map((doc) => LivestockModel.fromJson(doc.data()..['id'] = doc.id))
          .toList();
    });
  }

  @override
  Future<void> addLivestock(LivestockModel livestock) async {
    await _firestore.collection(_collection).add(livestock.toJson());
  }

  @override
  Future<void> updateLivestock(LivestockModel livestock) async {
    await _firestore
        .collection(_collection)
        .doc(livestock.id)
        .update(livestock.toJson());
  }

  @override
  Future<void> deleteLivestock(String id) async {
    await _firestore.collection(_collection).doc(id).delete();
  }
}
