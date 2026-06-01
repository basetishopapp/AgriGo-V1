// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'worker_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$WorkerModelImpl _$$WorkerModelImplFromJson(Map<String, dynamic> json) =>
    _$WorkerModelImpl(
      id: json['id'] as String,
      fullName: json['fullName'] as String,
      role: json['role'] as String,
      phoneNumber: json['phoneNumber'] as String,
      isActive: json['isActive'] as bool,
      imageUrl: json['imageUrl'] as String?,
      joinedDate: json['joinedDate'] == null
          ? null
          : DateTime.parse(json['joinedDate'] as String),
    );

Map<String, dynamic> _$$WorkerModelImplToJson(_$WorkerModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'fullName': instance.fullName,
      'role': instance.role,
      'phoneNumber': instance.phoneNumber,
      'isActive': instance.isActive,
      'imageUrl': instance.imageUrl,
      'joinedDate': instance.joinedDate?.toIso8601String(),
    };
