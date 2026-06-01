import 'package:freezed_annotation/freezed_annotation.dart';

part 'crop.freezed.dart';
part 'crop.g.dart';

@freezed
class Crop with _$Crop {
  const factory Crop({
    required String id,
    required String name,
    required String variety,
    required double areaSize, // in hectares
    required DateTime plantedDate,
    required String status, // Planning, Planted, Growing, Harvesting, Harvested
    String? fieldLocation,
    required DateTime expectedHarvestDate,
    required DateTime createdAt,
  }) = _Crop;

  factory Crop.fromJson(Map<String, dynamic> json) => _$CropFromJson(json);
}
