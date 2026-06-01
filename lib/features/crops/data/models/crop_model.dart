import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/crop.dart';

part 'crop_model.freezed.dart';
part 'crop_model.g.dart';

@freezed
class CropModel with _$CropModel {
  const factory CropModel({
    required String id,
    required String name,
    required String variety,
    required DateTime plantedDate,
    required String status,
    required String fieldLocation,
    required DateTime expectedHarvestDate,
    double? areaSize,
    String? imageUrl,
    String? notes,
    DateTime? lastIrrigationDate,
    DateTime? lastFertilizationDate,
    @Default([]) List<String> pestLogs,
  }) = _CropModel;

  factory CropModel.fromJson(Map<String, dynamic> json) =>
      _$CropModelFromJson(json);

  factory CropModel.fromEntity(Crop entity) {
    return CropModel(
      id: entity.id,
      name: entity.name,
      variety: entity.variety,
      plantedDate: entity.plantedDate,
      status: entity.status,
      fieldLocation: entity.fieldLocation,
      expectedHarvestDate: entity.expectedHarvestDate,
      areaSize: entity.areaSize,
      imageUrl: entity.imageUrl,
      notes: entity.notes,
      lastIrrigationDate: entity.lastIrrigationDate,
      lastFertilizationDate: entity.lastFertilizationDate,
      pestLogs: entity.pestLogs,
    );
  }

  Crop toEntity() {
    return Crop(
      id: id,
      name: name,
      variety: variety,
      plantedDate: plantedDate,
      status: status,
      fieldLocation: fieldLocation,
      expectedHarvestDate: expectedHarvestDate,
      areaSize: areaSize,
      imageUrl: imageUrl,
      notes: notes,
      lastIrrigationDate: lastIrrigationDate,
      lastFertilizationDate: lastFertilizationDate,
      pestLogs: pestLogs,
    );
  }
}
