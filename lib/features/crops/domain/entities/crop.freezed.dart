// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'crop.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Crop _$CropFromJson(Map<String, dynamic> json) {
  return _Crop.fromJson(json);
}

/// @nodoc
mixin _$Crop {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get variety => throw _privateConstructorUsedError;
  double get areaSize => throw _privateConstructorUsedError; // in hectares
  DateTime get plantedDate => throw _privateConstructorUsedError;
  String get status =>
      throw _privateConstructorUsedError; // Planning, Planted, Growing, Harvesting, Harvested
  String? get fieldLocation => throw _privateConstructorUsedError;
  DateTime get expectedHarvestDate => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CropCopyWith<Crop> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CropCopyWith<$Res> {
  factory $CropCopyWith(Crop value, $Res Function(Crop) then) =
      _$CropCopyWithImpl<$Res, Crop>;
  @useResult
  $Res call(
      {String id,
      String name,
      String variety,
      double areaSize,
      DateTime plantedDate,
      String status,
      String? fieldLocation,
      DateTime expectedHarvestDate,
      DateTime createdAt});
}

/// @nodoc
class _$CropCopyWithImpl<$Res, $Val extends Crop>
    implements $CropCopyWith<$Res> {
  _$CropCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? variety = null,
    Object? areaSize = null,
    Object? plantedDate = null,
    Object? status = null,
    Object? fieldLocation = freezed,
    Object? expectedHarvestDate = null,
    Object? createdAt = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      variety: null == variety
          ? _value.variety
          : variety // ignore: cast_nullable_to_non_nullable
              as String,
      areaSize: null == areaSize
          ? _value.areaSize
          : areaSize // ignore: cast_nullable_to_non_nullable
              as double,
      plantedDate: null == plantedDate
          ? _value.plantedDate
          : plantedDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      fieldLocation: freezed == fieldLocation
          ? _value.fieldLocation
          : fieldLocation // ignore: cast_nullable_to_non_nullable
              as String?,
      expectedHarvestDate: null == expectedHarvestDate
          ? _value.expectedHarvestDate
          : expectedHarvestDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CropImplCopyWith<$Res> implements $CropCopyWith<$Res> {
  factory _$$CropImplCopyWith(
          _$CropImpl value, $Res Function(_$CropImpl) then) =
      __$$CropImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String name,
      String variety,
      double areaSize,
      DateTime plantedDate,
      String status,
      String? fieldLocation,
      DateTime expectedHarvestDate,
      DateTime createdAt});
}

/// @nodoc
class __$$CropImplCopyWithImpl<$Res>
    extends _$CropCopyWithImpl<$Res, _$CropImpl>
    implements _$$CropImplCopyWith<$Res> {
  __$$CropImplCopyWithImpl(_$CropImpl _value, $Res Function(_$CropImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? variety = null,
    Object? areaSize = null,
    Object? plantedDate = null,
    Object? status = null,
    Object? fieldLocation = freezed,
    Object? expectedHarvestDate = null,
    Object? createdAt = null,
  }) {
    return _then(_$CropImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      variety: null == variety
          ? _value.variety
          : variety // ignore: cast_nullable_to_non_nullable
              as String,
      areaSize: null == areaSize
          ? _value.areaSize
          : areaSize // ignore: cast_nullable_to_non_nullable
              as double,
      plantedDate: null == plantedDate
          ? _value.plantedDate
          : plantedDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      fieldLocation: freezed == fieldLocation
          ? _value.fieldLocation
          : fieldLocation // ignore: cast_nullable_to_non_nullable
              as String?,
      expectedHarvestDate: null == expectedHarvestDate
          ? _value.expectedHarvestDate
          : expectedHarvestDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CropImpl implements _Crop {
  const _$CropImpl(
      {required this.id,
      required this.name,
      required this.variety,
      required this.areaSize,
      required this.plantedDate,
      required this.status,
      this.fieldLocation,
      required this.expectedHarvestDate,
      required this.createdAt});

  factory _$CropImpl.fromJson(Map<String, dynamic> json) =>
      _$$CropImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String variety;
  @override
  final double areaSize;
// in hectares
  @override
  final DateTime plantedDate;
  @override
  final String status;
// Planning, Planted, Growing, Harvesting, Harvested
  @override
  final String? fieldLocation;
  @override
  final DateTime expectedHarvestDate;
  @override
  final DateTime createdAt;

  @override
  String toString() {
    return 'Crop(id: $id, name: $name, variety: $variety, areaSize: $areaSize, plantedDate: $plantedDate, status: $status, fieldLocation: $fieldLocation, expectedHarvestDate: $expectedHarvestDate, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CropImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.variety, variety) || other.variety == variety) &&
            (identical(other.areaSize, areaSize) ||
                other.areaSize == areaSize) &&
            (identical(other.plantedDate, plantedDate) ||
                other.plantedDate == plantedDate) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.fieldLocation, fieldLocation) ||
                other.fieldLocation == fieldLocation) &&
            (identical(other.expectedHarvestDate, expectedHarvestDate) ||
                other.expectedHarvestDate == expectedHarvestDate) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, variety, areaSize,
      plantedDate, status, fieldLocation, expectedHarvestDate, createdAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CropImplCopyWith<_$CropImpl> get copyWith =>
      __$$CropImplCopyWithImpl<_$CropImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CropImplToJson(
      this,
    );
  }
}

abstract class _Crop implements Crop {
  const factory _Crop(
      {required final String id,
      required final String name,
      required final String variety,
      required final double areaSize,
      required final DateTime plantedDate,
      required final String status,
      final String? fieldLocation,
      required final DateTime expectedHarvestDate,
      required final DateTime createdAt}) = _$CropImpl;

  factory _Crop.fromJson(Map<String, dynamic> json) = _$CropImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get variety;
  @override
  double get areaSize;
  @override // in hectares
  DateTime get plantedDate;
  @override
  String get status;
  @override // Planning, Planted, Growing, Harvesting, Harvested
  String? get fieldLocation;
  @override
  DateTime get expectedHarvestDate;
  @override
  DateTime get createdAt;
  @override
  @JsonKey(ignore: true)
  _$$CropImplCopyWith<_$CropImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
