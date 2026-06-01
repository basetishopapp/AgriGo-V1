import 'package:uuid/uuid.dart';
import '../../domain/entities/crop.dart';
import '../../domain/repositories/crop_repository.dart';
import '../datasources/crop_remote_datasource.dart';
import '../datasources/crop_local_datasource.dart';
import '../models/crop_model.dart';
import '../../../services/sync_service.dart';
import '../../../models/sync_operation.dart';

class CropRepositoryImpl implements CropRepository {
  final CropRemoteDataSource _remoteDataSource;
  final CropLocalDataSource _localDataSource;
  final SyncService _syncService;

  CropRepositoryImpl(this._remoteDataSource, this._localDataSource, this._syncService);

  @override
  Stream<List<Crop>> getCrops() {
    return _remoteDataSource.getCrops().map((models) {
      _localDataSource.cacheCrops(models);
      return models.map((model) => model.toEntity()).toList();
    });
  }

  @override
  Future<void> addCrop(Crop crop) async {
    final model = CropModel.fromEntity(crop);
    await _localDataSource.saveCrop(model);

    await _syncService.addToQueue(SyncOperation(
      id: const Uuid().v4(),
      collection: 'crops',
      action: 'CREATE',
      data: model.toJson(),
      timestamp: DateTime.now(),
    ));
  }

  @override
  Future<void> updateCrop(Crop crop) async {
    final model = CropModel.fromEntity(crop);
    await _localDataSource.saveCrop(model);

    await _syncService.addToQueue(SyncOperation(
      id: const Uuid().v4(),
      collection: 'crops',
      action: 'UPDATE',
      data: model.toJson(),
      timestamp: DateTime.now(),
    ));
  }

  @override
  Future<void> deleteCrop(String id) async {
    await _localDataSource.deleteCrop(id);

    await _syncService.addToQueue(SyncOperation(
      id: const Uuid().v4(),
      collection: 'crops',
      action: 'DELETE',
      data: {'id': id},
      timestamp: DateTime.now(),
    ));
  }
}
