// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'crop_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CropModel _$CropModelFromJson(Map<String, dynamic> json) {
  return _CropModel.fromJson(json);
}

/// @nodoc
mixin _$CropModel {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get variety => throw _privateConstructorUsedError;
  DateTime get plantedDate => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  String get fieldLocation => throw _privateConstructorUsedError;
  DateTime get expectedHarvestDate => throw _privateConstructorUsedError;
  double? get areaSize => throw _privateConstructorUsedError;
  String? get imageUrl => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  DateTime? get lastIrrigationDate => throw _privateConstructorUsedError;
  DateTime? get lastFertilizationDate => throw _privateConstructorUsedError;
  List<String> get pestLogs => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CropModelCopyWith<CropModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CropModelCopyWith<$Res> {
  factory $CropModelCopyWith(CropModel value, $Res Function(CropModel) then) =
      _$CropModelCopyWithImpl<$Res, CropModel>;
  @useResult
  $Res call(
      {String id,
      String name,
      String variety,
      DateTime plantedDate,
      String status,
      String fieldLocation,
      DateTime expectedHarvestDate,
      double? areaSize,
      String? imageUrl,
      String? notes,
      DateTime? lastIrrigationDate,
      DateTime? lastFertilizationDate,
      List<String> pestLogs});
}

/// @nodoc
class _$CropModelCopyWithImpl<$Res, $Val extends CropModel>
    implements $CropModelCopyWith<$Res> {
  _$CropModelCopyWithImpl(this._value, this._then);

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
    Object? plantedDate = null,
    Object? status = null,
    Object? fieldLocation = null,
    Object? expectedHarvestDate = null,
    Object? areaSize = freezed,
    Object? imageUrl = freezed,
    Object? notes = freezed,
    Object? lastIrrigationDate = freezed,
    Object? lastFertilizationDate = freezed,
    Object? pestLogs = null,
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
      plantedDate: null == plantedDate
          ? _value.plantedDate
          : plantedDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      fieldLocation: null == fieldLocation
          ? _value.fieldLocation
          : fieldLocation // ignore: cast_nullable_to_non_nullable
              as String,
      expectedHarvestDate: null == expectedHarvestDate
          ? _value.expectedHarvestDate
          : expectedHarvestDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      areaSize: freezed == areaSize
          ? _value.areaSize
          : areaSize // ignore: cast_nullable_to_non_nullable
              as double?,
      imageUrl: freezed == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      lastIrrigationDate: freezed == lastIrrigationDate
          ? _value.lastIrrigationDate
          : lastIrrigationDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      lastFertilizationDate: freezed == lastFertilizationDate
          ? _value.lastFertilizationDate
          : lastFertilizationDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      pestLogs: null == pestLogs
          ? _value.pestLogs
          : pestLogs // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CropModelImplCopyWith<$Res>
    implements $CropModelCopyWith<$Res> {
  factory _$$CropModelImplCopyWith(
          _$CropModelImpl value, $Res Function(_$CropModelImpl) then) =
      __$$CropModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String name,
      String variety,
      DateTime plantedDate,
      String status,
      String fieldLocation,
      DateTime expectedHarvestDate,
      double? areaSize,
      String? imageUrl,
      String? notes,
      DateTime? lastIrrigationDate,
      DateTime? lastFertilizationDate,
      List<String> pestLogs});
}

/// @nodoc
class __$$CropModelImplCopyWithImpl<$Res>
    extends _$CropModelCopyWithImpl<$Res, _$CropModelImpl>
    implements _$$CropModelImplCopyWith<$Res> {
  __$$CropModelImplCopyWithImpl(
      _$CropModelImpl _value, $Res Function(_$CropModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? variety = null,
    Object? plantedDate = null,
    Object? status = null,
    Object? fieldLocation = null,
    Object? expectedHarvestDate = null,
    Object? areaSize = freezed,
    Object? imageUrl = freezed,
    Object? notes = freezed,
    Object? lastIrrigationDate = freezed,
    Object? lastFertilizationDate = freezed,
    Object? pestLogs = null,
  }) {
    return _then(_$CropModelImpl(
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
      plantedDate: null == plantedDate
          ? _value.plantedDate
          : plantedDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      fieldLocation: null == fieldLocation
          ? _value.fieldLocation
          : fieldLocation // ignore: cast_nullable_to_non_nullable
              as String,
      expectedHarvestDate: null == expectedHarvestDate
          ? _value.expectedHarvestDate
          : expectedHarvestDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      areaSize: freezed == areaSize
          ? _value.areaSize
          : areaSize // ignore: cast_nullable_to_non_nullable
              as double?,
      imageUrl: freezed == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      lastIrrigationDate: freezed == lastIrrigationDate
          ? _value.lastIrrigationDate
          : lastIrrigationDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      lastFertilizationDate: freezed == lastFertilizationDate
          ? _value.lastFertilizationDate
          : lastFertilizationDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      pestLogs: null == pestLogs
          ? _value._pestLogs
          : pestLogs // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CropModelImpl implements _CropModel {
  const _$CropModelImpl(
      {required this.id,
      required this.name,
      required this.variety,
      required this.plantedDate,
      required this.status,
      required this.fieldLocation,
      required this.expectedHarvestDate,
      this.areaSize,
      this.imageUrl,
      this.notes,
      this.lastIrrigationDate,
      this.lastFertilizationDate,
      final List<String> pestLogs = const []})
      : _pestLogs = pestLogs;

  factory _$CropModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$CropModelImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String variety;
  @override
  final DateTime plantedDate;
  @override
  final String status;
  @override
  final String fieldLocation;
  @override
  final DateTime expectedHarvestDate;
  @override
  final double? areaSize;
  @override
  final String? imageUrl;
  @override
  final String? notes;
  @override
  final DateTime? lastIrrigationDate;
  @override
  final DateTime? lastFertilizationDate;
  final List<String> _pestLogs;
  @override
  @JsonKey()
  List<String> get pestLogs {
    if (_pestLogs is EqualUnmodifiableListView) return _pestLogs;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_pestLogs);
  }

  @override
  String toString() {
    return 'CropModel(id: $id, name: $name, variety: $variety, plantedDate: $plantedDate, status: $status, fieldLocation: $fieldLocation, expectedHarvestDate: $expectedHarvestDate, areaSize: $areaSize, imageUrl: $imageUrl, notes: $notes, lastIrrigationDate: $lastIrrigationDate, lastFertilizationDate: $lastFertilizationDate, pestLogs: $pestLogs)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CropModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.variety, variety) || other.variety == variety) &&
            (identical(other.plantedDate, plantedDate) ||
                other.plantedDate == plantedDate) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.fieldLocation, fieldLocation) ||
                other.fieldLocation == fieldLocation) &&
            (identical(other.expectedHarvestDate, expectedHarvestDate) ||
                other.expectedHarvestDate == expectedHarvestDate) &&
            (identical(other.areaSize, areaSize) ||
                other.areaSize == areaSize) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.lastIrrigationDate, lastIrrigationDate) ||
                other.lastIrrigationDate == lastIrrigationDate) &&
            (identical(other.lastFertilizationDate, lastFertilizationDate) ||
                other.lastFertilizationDate == lastFertilizationDate) &&
            const DeepCollectionEquality().equals(other._pestLogs, _pestLogs));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      name,
      variety,
      plantedDate,
      status,
      fieldLocation,
      expectedHarvestDate,
      areaSize,
      imageUrl,
      notes,
      lastIrrigationDate,
      lastFertilizationDate,
      const DeepCollectionEquality().hash(_pestLogs));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CropModelImplCopyWith<_$CropModelImpl> get copyWith =>
      __$$CropModelImplCopyWithImpl<_$CropModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CropModelImplToJson(
      this,
    );
  }
}

abstract class _CropModel implements CropModel {
  const factory _CropModel(
      {required final String id,
      required final String name,
      required final String variety,
      required final DateTime plantedDate,
      required final String status,
      required final String fieldLocation,
      required final DateTime expectedHarvestDate,
      final double? areaSize,
      final String? imageUrl,
      final String? notes,
      final DateTime? lastIrrigationDate,
      final DateTime? lastFertilizationDate,
      final List<String> pestLogs}) = _$CropModelImpl;

  factory _CropModel.fromJson(Map<String, dynamic> json) =
      _$CropModelImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get variety;
  @override
  DateTime get plantedDate;
  @override
  String get status;
  @override
  String get fieldLocation;
  @override
  DateTime get expectedHarvestDate;
  @override
  double? get areaSize;
  @override
  String? get imageUrl;
  @override
  String? get notes;
  @override
  DateTime? get lastIrrigationDate;
  @override
  DateTime? get lastFertilizationDate;
  @override
  List<String> get pestLogs;
  @override
  @JsonKey(ignore: true)
  _$$CropModelImplCopyWith<_$CropModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
