import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/livestock.dart';

part 'livestock_model.freezed.dart';
part 'livestock_model.g.dart';

@freezed
class LivestockModel with _$LivestockModel {
  const factory LivestockModel({
    required String id,
    required String tagId,
    required String species,
    required String breed,
    required String gender,
    required DateTime dateOfBirth,
    required String healthStatus,
    double? weight,
    String? imageUrl,
    String? notes,
    required DateTime lastVaccinationDate,
    @Default(false) bool isPregnant,
    DateTime? expectedDeliveryDate,
    @Default(false) bool isForSale,
    double? salePrice,
  }) = _LivestockModel;

  factory LivestockModel.fromJson(Map<String, dynamic> json) =>
      _$LivestockModelFromJson(json);

  factory LivestockModel.fromEntity(Livestock entity) {
    return LivestockModel(
      id: entity.id,
      tagId: entity.tagId,
      species: entity.species,
      breed: entity.breed,
      gender: entity.gender,
      dateOfBirth: entity.dateOfBirth,
      healthStatus: entity.healthStatus,
      weight: entity.weight,
      imageUrl: entity.imageUrl,
      notes: entity.notes,
      lastVaccinationDate: entity.lastVaccinationDate,
      isPregnant: entity.isPregnant,
      expectedDeliveryDate: entity.expectedDeliveryDate,
      isForSale: entity.isForSale,
      salePrice: entity.salePrice,
    );
  }

  Livestock toEntity() {
    return Livestock(
      id: id,
      tagId: tagId,
      species: species,
      breed: breed,
      gender: gender,
      dateOfBirth: dateOfBirth,
      healthStatus: healthStatus,
      weight: weight,
      imageUrl: imageUrl,
      notes: notes,
      lastVaccinationDate: lastVaccinationDate,
      isPregnant: isPregnant,
      expectedDeliveryDate: expectedDeliveryDate,
      isForSale: isForSale,
      salePrice: salePrice,
    );
  }
}
