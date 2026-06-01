// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'livestock_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LivestockModelImpl _$$LivestockModelImplFromJson(Map<String, dynamic> json) =>
    _$LivestockModelImpl(
      id: json['id'] as String,
      tagId: json['tagId'] as String,
      species: json['species'] as String,
      breed: json['breed'] as String,
      gender: json['gender'] as String,
      dateOfBirth: DateTime.parse(json['dateOfBirth'] as String),
      healthStatus: json['healthStatus'] as String,
      weight: (json['weight'] as num?)?.toDouble(),
      imageUrl: json['imageUrl'] as String?,
      notes: json['notes'] as String?,
      lastVaccinationDate:
          DateTime.parse(json['lastVaccinationDate'] as String),
      isPregnant: json['isPregnant'] as bool? ?? false,
      expectedDeliveryDate: json['expectedDeliveryDate'] == null
          ? null
          : DateTime.parse(json['expectedDeliveryDate'] as String),
      isForSale: json['isForSale'] as bool? ?? false,
      salePrice: (json['salePrice'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$$LivestockModelImplToJson(
        _$LivestockModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'tagId': instance.tagId,
      'species': instance.species,
      'breed': instance.breed,
      'gender': instance.gender,
      'dateOfBirth': instance.dateOfBirth.toIso8601String(),
      'healthStatus': instance.healthStatus,
      'weight': instance.weight,
      'imageUrl': instance.imageUrl,
      'notes': instance.notes,
      'lastVaccinationDate': instance.lastVaccinationDate.toIso8601String(),
      'isPregnant': instance.isPregnant,
      'expectedDeliveryDate': instance.expectedDeliveryDate?.toIso8601String(),
      'isForSale': instance.isForSale,
      'salePrice': instance.salePrice,
    };
