import '../entities/animal.dart';

abstract class LivestockRepository {
  Stream<List<Animal>> getAnimals();
  Future<void> addAnimal(Animal animal);
  Future<void> updateAnimal(Animal animal);
  Future<void> deleteAnimal(String id);
  Future<void> logVaccination(String animalId, String vaccineName);
}
