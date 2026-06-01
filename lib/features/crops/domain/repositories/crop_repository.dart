import '../entities/crop.dart';

abstract class CropRepository {
  Stream<List<Crop>> getCrops();
  Future<void> addCrop(Crop crop);
  Future<void> updateCrop(Crop crop);
  Future<void> deleteCrop(String id);
}
