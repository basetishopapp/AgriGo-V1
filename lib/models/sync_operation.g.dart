// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sync_operation.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SyncOperationImpl _$$SyncOperationImplFromJson(Map<String, dynamic> json) =>
    _$SyncOperationImpl(
      id: json['id'] as String,
      collection: json['collection'] as String,
      action: json['action'] as String,
      data: json['data'] as Map<String, dynamic>,
      timestamp: DateTime.parse(json['timestamp'] as String),
    );

Map<String, dynamic> _$$SyncOperationImplToJson(_$SyncOperationImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'collection': instance.collection,
      'action': instance.action,
      'data': instance.data,
      'timestamp': instance.timestamp.toIso8601String(),
    };
