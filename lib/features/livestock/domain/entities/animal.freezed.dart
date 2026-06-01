// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'animal.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Animal _$AnimalFromJson(Map<String, dynamic> json) {
  return _Animal.fromJson(json);
}

/// @nodoc
mixin _$Animal {
  String get id => throw _privateConstructorUsedError;
  String get tagId => throw _privateConstructorUsedError;
  String get breed => throw _privateConstructorUsedError;
  String get type =>
      throw _privateConstructorUsedError; // Cattle, Goat, Sheep, etc.
  String get gender => throw _privateConstructorUsedError;
  DateTime get dateOfBirth => throw _privateConstructorUsedError;
  double get weight => throw _privateConstructorUsedError;
  String get healthStatus => throw _privateConstructorUsedError;
  bool get isPregnant => throw _privateConstructorUsedError;
  DateTime? get expectedDeliveryDate => throw _privateConstructorUsedError;
  bool get isForSale => throw _privateConstructorUsedError;
  double? get salePrice => throw _privateConstructorUsedError;
  DateTime get lastVaccinationDate => throw _privateConstructorUsedError;
  List<String> get vaccinationHistory => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $AnimalCopyWith<Animal> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AnimalCopyWith<$Res> {
  factory $AnimalCopyWith(Animal value, $Res Function(Animal) then) =
      _$AnimalCopyWithImpl<$Res, Animal>;
  @useResult
  $Res call(
      {String id,
      String tagId,
      String breed,
      String type,
      String gender,
      DateTime dateOfBirth,
      double weight,
      String healthStatus,
      bool isPregnant,
      DateTime? expectedDeliveryDate,
      bool isForSale,
      double? salePrice,
      DateTime lastVaccinationDate,
      List<String> vaccinationHistory,
      DateTime createdAt});
}

/// @nodoc
class _$AnimalCopyWithImpl<$Res, $Val extends Animal>
    implements $AnimalCopyWith<$Res> {
  _$AnimalCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? tagId = null,
    Object? breed = null,
    Object? type = null,
    Object? gender = null,
    Object? dateOfBirth = null,
    Object? weight = null,
    Object? healthStatus = null,
    Object? isPregnant = null,
    Object? expectedDeliveryDate = freezed,
    Object? isForSale = null,
    Object? salePrice = freezed,
    Object? lastVaccinationDate = null,
    Object? vaccinationHistory = null,
    Object? createdAt = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      tagId: null == tagId
          ? _value.tagId
          : tagId // ignore: cast_nullable_to_non_nullable
              as String,
      breed: null == breed
          ? _value.breed
          : breed // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      gender: null == gender
          ? _value.gender
          : gender // ignore: cast_nullable_to_non_nullable
              as String,
      dateOfBirth: null == dateOfBirth
          ? _value.dateOfBirth
          : dateOfBirth // ignore: cast_nullable_to_non_nullable
              as DateTime,
      weight: null == weight
          ? _value.weight
          : weight // ignore: cast_nullable_to_non_nullable
              as double,
      healthStatus: null == healthStatus
          ? _value.healthStatus
          : healthStatus // ignore: cast_nullable_to_non_nullable
              as String,
      isPregnant: null == isPregnant
          ? _value.isPregnant
          : isPregnant // ignore: cast_nullable_to_non_nullable
              as bool,
      expectedDeliveryDate: freezed == expectedDeliveryDate
          ? _value.expectedDeliveryDate
          : expectedDeliveryDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      isForSale: null == isForSale
          ? _value.isForSale
          : isForSale // ignore: cast_nullable_to_non_nullable
              as bool,
      salePrice: freezed == salePrice
          ? _value.salePrice
          : salePrice // ignore: cast_nullable_to_non_nullable
              as double?,
      lastVaccinationDate: null == lastVaccinationDate
          ? _value.lastVaccinationDate
          : lastVaccinationDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      vaccinationHistory: null == vaccinationHistory
          ? _value.vaccinationHistory
          : vaccinationHistory // ignore: cast_nullable_to_non_nullable
              as List<String>,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AnimalImplCopyWith<$Res> implements $AnimalCopyWith<$Res> {
  factory _$$AnimalImplCopyWith(
          _$AnimalImpl value, $Res Function(_$AnimalImpl) then) =
      __$$AnimalImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String tagId,
      String breed,
      String type,
      String gender,
      DateTime dateOfBirth,
      double weight,
      String healthStatus,
      bool isPregnant,
      DateTime? expectedDeliveryDate,
      bool isForSale,
      double? salePrice,
      DateTime lastVaccinationDate,
      List<String> vaccinationHistory,
      DateTime createdAt});
}

/// @nodoc
class __$$AnimalImplCopyWithImpl<$Res>
    extends _$AnimalCopyWithImpl<$Res, _$AnimalImpl>
    implements _$$AnimalImplCopyWith<$Res> {
  __$$AnimalImplCopyWithImpl(
      _$AnimalImpl _value, $Res Function(_$AnimalImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? tagId = null,
    Object? breed = null,
    Object? type = null,
    Object? gender = null,
    Object? dateOfBirth = null,
    Object? weight = null,
    Object? healthStatus = null,
    Object? isPregnant = null,
    Object? expectedDeliveryDate = freezed,
    Object? isForSale = null,
    Object? salePrice = freezed,
    Object? lastVaccinationDate = null,
    Object? vaccinationHistory = null,
    Object? createdAt = null,
  }) {
    return _then(_$AnimalImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      tagId: null == tagId
          ? _value.tagId
          : tagId // ignore: cast_nullable_to_non_nullable
              as String,
      breed: null == breed
          ? _value.breed
          : breed // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      gender: null == gender
          ? _value.gender
          : gender // ignore: cast_nullable_to_non_nullable
              as String,
      dateOfBirth: null == dateOfBirth
          ? _value.dateOfBirth
          : dateOfBirth // ignore: cast_nullable_to_non_nullable
              as DateTime,
      weight: null == weight
          ? _value.weight
          : weight // ignore: cast_nullable_to_non_nullable
              as double,
      healthStatus: null == healthStatus
          ? _value.healthStatus
          : healthStatus // ignore: cast_nullable_to_non_nullable
              as String,
      isPregnant: null == isPregnant
          ? _value.isPregnant
          : isPregnant // ignore: cast_nullable_to_non_nullable
              as bool,
      expectedDeliveryDate: freezed == expectedDeliveryDate
          ? _value.expectedDeliveryDate
          : expectedDeliveryDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      isForSale: null == isForSale
          ? _value.isForSale
          : isForSale // ignore: cast_nullable_to_non_nullable
              as bool,
      salePrice: freezed == salePrice
          ? _value.salePrice
          : salePrice // ignore: cast_nullable_to_non_nullable
              as double?,
      lastVaccinationDate: null == lastVaccinationDate
          ? _value.lastVaccinationDate
          : lastVaccinationDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      vaccinationHistory: null == vaccinationHistory
          ? _value._vaccinationHistory
          : vaccinationHistory // ignore: cast_nullable_to_non_nullable
              as List<String>,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AnimalImpl implements _Animal {
  const _$AnimalImpl(
      {required this.id,
      required this.tagId,
      required this.breed,
      required this.type,
      required this.gender,
      required this.dateOfBirth,
      required this.weight,
      required this.healthStatus,
      this.isPregnant = false,
      this.expectedDeliveryDate,
      this.isForSale = false,
      this.salePrice,
      required this.lastVaccinationDate,
      required final List<String> vaccinationHistory,
      required this.createdAt})
      : _vaccinationHistory = vaccinationHistory;

  factory _$AnimalImpl.fromJson(Map<String, dynamic> json) =>
      _$$AnimalImplFromJson(json);

  @override
  final String id;
  @override
  final String tagId;
  @override
  final String breed;
  @override
  final String type;
// Cattle, Goat, Sheep, etc.
  @override
  final String gender;
  @override
  final DateTime dateOfBirth;
  @override
  final double weight;
  @override
  final String healthStatus;
  @override
  @JsonKey()
  final bool isPregnant;
  @override
  final DateTime? expectedDeliveryDate;
  @override
  @JsonKey()
  final bool isForSale;
  @override
  final double? salePrice;
  @override
  final DateTime lastVaccinationDate;
  final List<String> _vaccinationHistory;
  @override
  List<String> get vaccinationHistory {
    if (_vaccinationHistory is EqualUnmodifiableListView)
      return _vaccinationHistory;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_vaccinationHistory);
  }

  @override
  final DateTime createdAt;

  @override
  String toString() {
    return 'Animal(id: $id, tagId: $tagId, breed: $breed, type: $type, gender: $gender, dateOfBirth: $dateOfBirth, weight: $weight, healthStatus: $healthStatus, isPregnant: $isPregnant, expectedDeliveryDate: $expectedDeliveryDate, isForSale: $isForSale, salePrice: $salePrice, lastVaccinationDate: $lastVaccinationDate, vaccinationHistory: $vaccinationHistory, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AnimalImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.tagId, tagId) || other.tagId == tagId) &&
            (identical(other.breed, breed) || other.breed == breed) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.gender, gender) || other.gender == gender) &&
            (identical(other.dateOfBirth, dateOfBirth) ||
                other.dateOfBirth == dateOfBirth) &&
            (identical(other.weight, weight) || other.weight == weight) &&
            (identical(other.healthStatus, healthStatus) ||
                other.healthStatus == healthStatus) &&
            (identical(other.isPregnant, isPregnant) ||
                other.isPregnant == isPregnant) &&
            (identical(other.expectedDeliveryDate, expectedDeliveryDate) ||
                other.expectedDeliveryDate == expectedDeliveryDate) &&
            (identical(other.isForSale, isForSale) ||
                other.isForSale == isForSale) &&
            (identical(other.salePrice, salePrice) ||
                other.salePrice == salePrice) &&
            (identical(other.lastVaccinationDate, lastVaccinationDate) ||
                other.lastVaccinationDate == lastVaccinationDate) &&
            const DeepCollectionEquality()
                .equals(other._vaccinationHistory, _vaccinationHistory) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      tagId,
      breed,
      type,
      gender,
      dateOfBirth,
      weight,
      healthStatus,
      isPregnant,
      expectedDeliveryDate,
      isForSale,
      salePrice,
      lastVaccinationDate,
      const DeepCollectionEquality().hash(_vaccinationHistory),
      createdAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AnimalImplCopyWith<_$AnimalImpl> get copyWith =>
      __$$AnimalImplCopyWithImpl<_$AnimalImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AnimalImplToJson(
      this,
    );
  }
}

abstract class _Animal implements Animal {
  const factory _Animal(
      {required final String id,
      required final String tagId,
      required final String breed,
      required final String type,
      required final String gender,
      required final DateTime dateOfBirth,
      required final double weight,
      required final String healthStatus,
      final bool isPregnant,
      final DateTime? expectedDeliveryDate,
      final bool isForSale,
      final double? salePrice,
      required final DateTime lastVaccinationDate,
      required final List<String> vaccinationHistory,
      required final DateTime createdAt}) = _$AnimalImpl;

  factory _Animal.fromJson(Map<String, dynamic> json) = _$AnimalImpl.fromJson;

  @override
  String get id;
  @override
  String get tagId;
  @override
  String get breed;
  @override
  String get type;
  @override // Cattle, Goat, Sheep, etc.
  String get gender;
  @override
  DateTime get dateOfBirth;
  @override
  double get weight;
  @override
  String get healthStatus;
  @override
  bool get isPregnant;
  @override
  DateTime? get expectedDeliveryDate;
  @override
  bool get isForSale;
  @override
  double? get salePrice;
  @override
  DateTime get lastVaccinationDate;
  @override
  List<String> get vaccinationHistory;
  @override
  DateTime get createdAt;
  @override
  @JsonKey(ignore: true)
  _$$AnimalImplCopyWith<_$AnimalImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
