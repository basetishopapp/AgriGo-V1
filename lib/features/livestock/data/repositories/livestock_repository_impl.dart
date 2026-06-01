import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/animal.dart';
import '../../domain/repositories/livestock_repository.dart';
import '../../../../core/constants/app_constants.dart';

class LivestockRepositoryImpl implements LivestockRepository {
  final FirebaseFirestore _firestore;
  final String _uid;

  LivestockRepositoryImpl(this._firestore, this._uid);

  CollectionReference<Map<String, dynamic>> get _collection =>
      _firestore.collection(AppConstants.usersCollection).doc(_uid).collection(AppConstants.livestockCollection);

  @override
  Stream<List<Animal>> getAnimals() {
    return _collection.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) => Animal.fromJson(doc.data())).toList();
    });
  }

  @override
  Future<void> addAnimal(Animal animal) async {
    await _collection.doc(animal.id).set(animal.toJson());
  }

  @override
  Future<void> updateAnimal(Animal animal) async {
    await _collection.doc(animal.id).update(animal.toJson());
  }

  @override
  Future<void> deleteAnimal(String id) async {
    await _collection.doc(id).delete();
  }

  @override
  Future<void> logVaccination(String animalId, String vaccineName) async {
    final now = DateTime.now();
    await _collection.doc(animalId).update({
      'lastVaccinationDate': now.toIso8601String(),
      'vaccinationHistory': FieldValue.arrayUnion([vaccineName]),
    });
  }
}
