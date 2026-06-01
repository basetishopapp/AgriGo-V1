// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'animal.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AnimalImpl _$$AnimalImplFromJson(Map<String, dynamic> json) => _$AnimalImpl(
      id: json['id'] as String,
      tagId: json['tagId'] as String,
      breed: json['breed'] as String,
      type: json['type'] as String,
      gender: json['gender'] as String,
      dateOfBirth: DateTime.parse(json['dateOfBirth'] as String),
      weight: (json['weight'] as num).toDouble(),
      healthStatus: json['healthStatus'] as String,
      isPregnant: json['isPregnant'] as bool? ?? false,
      expectedDeliveryDate: json['expectedDeliveryDate'] == null
          ? null
          : DateTime.parse(json['expectedDeliveryDate'] as String),
      isForSale: json['isForSale'] as bool? ?? false,
      salePrice: (json['salePrice'] as num?)?.toDouble(),
      lastVaccinationDate:
          DateTime.parse(json['lastVaccinationDate'] as String),
      vaccinationHistory: (json['vaccinationHistory'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      createdAt: DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$$AnimalImplToJson(_$AnimalImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'tagId': instance.tagId,
      'breed': instance.breed,
      'type': instance.type,
      'gender': instance.gender,
      'dateOfBirth': instance.dateOfBirth.toIso8601String(),
      'weight': instance.weight,
      'healthStatus': instance.healthStatus,
      'isPregnant': instance.isPregnant,
      'expectedDeliveryDate': instance.expectedDeliveryDate?.toIso8601String(),
      'isForSale': instance.isForSale,
      'salePrice': instance.salePrice,
      'lastVaccinationDate': instance.lastVaccinationDate.toIso8601String(),
      'vaccinationHistory': instance.vaccinationHistory,
      'createdAt': instance.createdAt.toIso8601String(),
    };
