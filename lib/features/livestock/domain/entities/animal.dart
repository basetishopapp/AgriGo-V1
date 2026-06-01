import 'package:freezed_annotation/freezed_annotation.dart';

part 'animal.freezed.dart';
part 'animal.g.dart';

@freezed
class Animal with _$Animal {
  const factory Animal({
    required String id,
    required String tagId,
    required String breed,
    required String type, // Cattle, Goat, Sheep, etc.
    required String gender,
    required DateTime dateOfBirth,
    required double weight,
    required String healthStatus,
    @Default(false) bool isPregnant,
    DateTime? expectedDeliveryDate,
    @Default(false) bool isForSale,
    double? salePrice,
    required DateTime lastVaccinationDate,
    required List<String> vaccinationHistory,
    required DateTime createdAt,
  }) = _Animal;

  factory Animal.fromJson(Map<String, dynamic> json) => _$AnimalFromJson(json);
}
