import 'package:hive_flutter/hive_flutter.dart';
import '../models/crop_model.dart';

abstract class CropLocalDataSource {
  Future<List<CropModel>> getCrops();
  Future<void> cacheCrops(List<CropModel> crops);
  Future<void> saveCrop(CropModel crop);
  Future<void> deleteCrop(String id);
}

class CropLocalDataSourceImpl implements CropLocalDataSource {
  final Box _box;

  CropLocalDataSourceImpl(this._box);

  @override
  Future<List<CropModel>> getCrops() async {
    return _box.values.map((v) => CropModel.fromJson(Map<String, dynamic>.from(v))).toList();
  }

  @override
  Future<void> cacheCrops(List<CropModel> crops) async {
    await _box.clear();
    for (var item in crops) {
      await _box.put(item.id, item.toJson());
    }
  }

  @override
  Future<void> saveCrop(CropModel crop) async {
    await _box.put(crop.id, crop.toJson());
  }

  @override
  Future<void> deleteCrop(String id) async {
    await _box.delete(id);
  }
}
