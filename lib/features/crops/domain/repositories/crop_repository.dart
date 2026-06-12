import '../entities/crop.dart';

abstract class CropRepository {
  Stream<List<Crop>> watchCrops(String userId);
  Future<void> addCrop(String userId, Crop crop);
  Future<void> updateCrop(String userId, Crop crop);
  Future<void> deleteCrop(String userId, String id);
}
