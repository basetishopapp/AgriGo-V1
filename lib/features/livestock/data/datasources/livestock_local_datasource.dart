import 'package:hive_flutter/hive_flutter.dart';
import '../models/livestock_model.dart';

abstract class LivestockLocalDataSource {
  Future<List<LivestockModel>> getLivestock();
  Future<void> cacheLivestock(List<LivestockModel> livestock);
  Future<void> saveLivestock(LivestockModel livestock);
  Future<void> deleteLivestock(String id);
}

class LivestockLocalDataSourceImpl implements LivestockLocalDataSource {
  final Box _box;

  LivestockLocalDataSourceImpl(this._box);

  @override
  Future<List<LivestockModel>> getLivestock() async {
    return _box.values.map((v) => LivestockModel.fromJson(Map<String, dynamic>.from(v))).toList();
  }

  @override
  Future<void> cacheLivestock(List<LivestockModel> livestock) async {
    await _box.clear();
    for (var item in livestock) {
      await _box.put(item.id, item.toJson());
    }
  }

  @override
  Future<void> saveLivestock(LivestockModel livestock) async {
    await _box.put(livestock.id, livestock.toJson());
  }

  @override
  Future<void> deleteLivestock(String id) async {
    await _box.delete(id);
  }
}
