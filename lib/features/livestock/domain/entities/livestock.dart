import 'package:freezed_annotation/freezed_annotation.dart';

part 'livestock.freezed.dart';

@freezed
class Livestock with _$Livestock {
  const factory Livestock({
    required String id,
    required String tagId,
    required String species, // e.g., Cattle, Sheep, Goat
    required String breed,
    required String gender,
    required DateTime dateOfBirth,
    required String healthStatus, // e.g., Healthy, Sick, Quarantined
    double? weight,
    String? imageUrl,
    String? notes,
    required DateTime lastVaccinationDate,
    @Default(false) bool isPregnant,
    DateTime? expectedDeliveryDate,
    @Default(false) bool isForSale,
    double? salePrice,
  }) = _Livestock;
}
