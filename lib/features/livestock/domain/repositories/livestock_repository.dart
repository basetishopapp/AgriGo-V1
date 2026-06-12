import '../entities/livestock.dart';

abstract class LivestockRepository {
  Stream<List<Livestock>> watchLivestock(String userId);
  Future<void> addLivestock(String userId, Livestock animal);
  Future<void> updateLivestock(String userId, Livestock animal);
  Future<void> deleteLivestock(String userId, String id);
}
