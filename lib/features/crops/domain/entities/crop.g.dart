// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'crop.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CropImpl _$$CropImplFromJson(Map<String, dynamic> json) => _$CropImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      variety: json['variety'] as String,
      areaSize: (json['areaSize'] as num).toDouble(),
      plantedDate: DateTime.parse(json['plantedDate'] as String),
      status: json['status'] as String,
      fieldLocation: json['fieldLocation'] as String?,
      expectedHarvestDate:
          DateTime.parse(json['expectedHarvestDate'] as String),
      createdAt: DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$$CropImplToJson(_$CropImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'variety': instance.variety,
      'areaSize': instance.areaSize,
      'plantedDate': instance.plantedDate.toIso8601String(),
      'status': instance.status,
      'fieldLocation': instance.fieldLocation,
      'expectedHarvestDate': instance.expectedHarvestDate.toIso8601String(),
      'createdAt': instance.createdAt.toIso8601String(),
    };
