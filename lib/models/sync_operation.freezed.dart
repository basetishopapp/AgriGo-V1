// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sync_operation.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SyncOperation _$SyncOperationFromJson(Map<String, dynamic> json) {
  return _SyncOperation.fromJson(json);
}

/// @nodoc
mixin _$SyncOperation {
  String get id => throw _privateConstructorUsedError;
  String get collection => throw _privateConstructorUsedError;
  String get action =>
      throw _privateConstructorUsedError; // 'CREATE', 'UPDATE', 'DELETE'
  Map<String, dynamic> get data => throw _privateConstructorUsedError;
  DateTime get timestamp => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $SyncOperationCopyWith<SyncOperation> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SyncOperationCopyWith<$Res> {
  factory $SyncOperationCopyWith(
          SyncOperation value, $Res Function(SyncOperation) then) =
      _$SyncOperationCopyWithImpl<$Res, SyncOperation>;
  @useResult
  $Res call(
      {String id,
      String collection,
      String action,
      Map<String, dynamic> data,
      DateTime timestamp});
}

/// @nodoc
class _$SyncOperationCopyWithImpl<$Res, $Val extends SyncOperation>
    implements $SyncOperationCopyWith<$Res> {
  _$SyncOperationCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? collection = null,
    Object? action = null,
    Object? data = null,
    Object? timestamp = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      collection: null == collection
          ? _value.collection
          : collection // ignore: cast_nullable_to_non_nullable
              as String,
      action: null == action
          ? _value.action
          : action // ignore: cast_nullable_to_non_nullable
              as String,
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SyncOperationImplCopyWith<$Res>
    implements $SyncOperationCopyWith<$Res> {
  factory _$$SyncOperationImplCopyWith(
          _$SyncOperationImpl value, $Res Function(_$SyncOperationImpl) then) =
      __$$SyncOperationImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String collection,
      String action,
      Map<String, dynamic> data,
      DateTime timestamp});
}

/// @nodoc
class __$$SyncOperationImplCopyWithImpl<$Res>
    extends _$SyncOperationCopyWithImpl<$Res, _$SyncOperationImpl>
    implements _$$SyncOperationImplCopyWith<$Res> {
  __$$SyncOperationImplCopyWithImpl(
      _$SyncOperationImpl _value, $Res Function(_$SyncOperationImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? collection = null,
    Object? action = null,
    Object? data = null,
    Object? timestamp = null,
  }) {
    return _then(_$SyncOperationImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      collection: null == collection
          ? _value.collection
          : collection // ignore: cast_nullable_to_non_nullable
              as String,
      action: null == action
          ? _value.action
          : action // ignore: cast_nullable_to_non_nullable
              as String,
      data: null == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SyncOperationImpl implements _SyncOperation {
  const _$SyncOperationImpl(
      {required this.id,
      required this.collection,
      required this.action,
      required final Map<String, dynamic> data,
      required this.timestamp})
      : _data = data;

  factory _$SyncOperationImpl.fromJson(Map<String, dynamic> json) =>
      _$$SyncOperationImplFromJson(json);

  @override
  final String id;
  @override
  final String collection;
  @override
  final String action;
// 'CREATE', 'UPDATE', 'DELETE'
  final Map<String, dynamic> _data;
// 'CREATE', 'UPDATE', 'DELETE'
  @override
  Map<String, dynamic> get data {
    if (_data is EqualUnmodifiableMapView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_data);
  }

  @override
  final DateTime timestamp;

  @override
  String toString() {
    return 'SyncOperation(id: $id, collection: $collection, action: $action, data: $data, timestamp: $timestamp)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SyncOperationImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.collection, collection) ||
                other.collection == collection) &&
            (identical(other.action, action) || other.action == action) &&
            const DeepCollectionEquality().equals(other._data, _data) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, collection, action,
      const DeepCollectionEquality().hash(_data), timestamp);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SyncOperationImplCopyWith<_$SyncOperationImpl> get copyWith =>
      __$$SyncOperationImplCopyWithImpl<_$SyncOperationImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SyncOperationImplToJson(
      this,
    );
  }
}

abstract class _SyncOperation implements SyncOperation {
  const factory _SyncOperation(
      {required final String id,
      required final String collection,
      required final String action,
      required final Map<String, dynamic> data,
      required final DateTime timestamp}) = _$SyncOperationImpl;

  factory _SyncOperation.fromJson(Map<String, dynamic> json) =
      _$SyncOperationImpl.fromJson;

  @override
  String get id;
  @override
  String get collection;
  @override
  String get action;
  @override // 'CREATE', 'UPDATE', 'DELETE'
  Map<String, dynamic> get data;
  @override
  DateTime get timestamp;
  @override
  @JsonKey(ignore: true)
  _$$SyncOperationImplCopyWith<_$SyncOperationImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
