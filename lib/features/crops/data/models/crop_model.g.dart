// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'crop_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CropModelImpl _$$CropModelImplFromJson(Map<String, dynamic> json) =>
    _$CropModelImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      variety: json['variety'] as String,
      plantedDate: DateTime.parse(json['plantedDate'] as String),
      status: json['status'] as String,
      fieldLocation: json['fieldLocation'] as String,
      expectedHarvestDate:
          DateTime.parse(json['expectedHarvestDate'] as String),
      areaSize: (json['areaSize'] as num?)?.toDouble(),
      imageUrl: json['imageUrl'] as String?,
      notes: json['notes'] as String?,
      lastIrrigationDate: json['lastIrrigationDate'] == null
          ? null
          : DateTime.parse(json['lastIrrigationDate'] as String),
      lastFertilizationDate: json['lastFertilizationDate'] == null
          ? null
          : DateTime.parse(json['lastFertilizationDate'] as String),
      pestLogs: (json['pestLogs'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$CropModelImplToJson(_$CropModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'variety': instance.variety,
      'plantedDate': instance.plantedDate.toIso8601String(),
      'status': instance.status,
      'fieldLocation': instance.fieldLocation,
      'expectedHarvestDate': instance.expectedHarvestDate.toIso8601String(),
      'areaSize': instance.areaSize,
      'imageUrl': instance.imageUrl,
      'notes': instance.notes,
      'lastIrrigationDate': instance.lastIrrigationDate?.toIso8601String(),
      'lastFertilizationDate':
          instance.lastFertilizationDate?.toIso8601String(),
      'pestLogs': instance.pestLogs,
    };
