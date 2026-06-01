// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'livestock.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$Livestock {
  String get id => throw _privateConstructorUsedError;
  String get tagId => throw _privateConstructorUsedError;
  String get species =>
      throw _privateConstructorUsedError; // e.g., Cattle, Sheep, Goat
  String get breed => throw _privateConstructorUsedError;
  String get gender => throw _privateConstructorUsedError;
  DateTime get dateOfBirth => throw _privateConstructorUsedError;
  String get healthStatus =>
      throw _privateConstructorUsedError; // e.g., Healthy, Sick, Quarantined
  double? get weight => throw _privateConstructorUsedError;
  String? get imageUrl => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  DateTime get lastVaccinationDate => throw _privateConstructorUsedError;
  bool get isPregnant => throw _privateConstructorUsedError;
  DateTime? get expectedDeliveryDate => throw _privateConstructorUsedError;
  bool get isForSale => throw _privateConstructorUsedError;
  double? get salePrice => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $LivestockCopyWith<Livestock> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LivestockCopyWith<$Res> {
  factory $LivestockCopyWith(Livestock value, $Res Function(Livestock) then) =
      _$LivestockCopyWithImpl<$Res, Livestock>;
  @useResult
  $Res call(
      {String id,
      String tagId,
      String species,
      String breed,
      String gender,
      DateTime dateOfBirth,
      String healthStatus,
      double? weight,
      String? imageUrl,
      String? notes,
      DateTime lastVaccinationDate,
      bool isPregnant,
      DateTime? expectedDeliveryDate,
      bool isForSale,
      double? salePrice});
}

/// @nodoc
class _$LivestockCopyWithImpl<$Res, $Val extends Livestock>
    implements $LivestockCopyWith<$Res> {
  _$LivestockCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? tagId = null,
    Object? species = null,
    Object? breed = null,
    Object? gender = null,
    Object? dateOfBirth = null,
    Object? healthStatus = null,
    Object? weight = freezed,
    Object? imageUrl = freezed,
    Object? notes = freezed,
    Object? lastVaccinationDate = null,
    Object? isPregnant = null,
    Object? expectedDeliveryDate = freezed,
    Object? isForSale = null,
    Object? salePrice = freezed,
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
      species: null == species
          ? _value.species
          : species // ignore: cast_nullable_to_non_nullable
              as String,
      breed: null == breed
          ? _value.breed
          : breed // ignore: cast_nullable_to_non_nullable
              as String,
      gender: null == gender
          ? _value.gender
          : gender // ignore: cast_nullable_to_non_nullable
              as String,
      dateOfBirth: null == dateOfBirth
          ? _value.dateOfBirth
          : dateOfBirth // ignore: cast_nullable_to_non_nullable
              as DateTime,
      healthStatus: null == healthStatus
          ? _value.healthStatus
          : healthStatus // ignore: cast_nullable_to_non_nullable
              as String,
      weight: freezed == weight
          ? _value.weight
          : weight // ignore: cast_nullable_to_non_nullable
              as double?,
      imageUrl: freezed == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      lastVaccinationDate: null == lastVaccinationDate
          ? _value.lastVaccinationDate
          : lastVaccinationDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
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
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LivestockImplCopyWith<$Res>
    implements $LivestockCopyWith<$Res> {
  factory _$$LivestockImplCopyWith(
          _$LivestockImpl value, $Res Function(_$LivestockImpl) then) =
      __$$LivestockImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String tagId,
      String species,
      String breed,
      String gender,
      DateTime dateOfBirth,
      String healthStatus,
      double? weight,
      String? imageUrl,
      String? notes,
      DateTime lastVaccinationDate,
      bool isPregnant,
      DateTime? expectedDeliveryDate,
      bool isForSale,
      double? salePrice});
}

/// @nodoc
class __$$LivestockImplCopyWithImpl<$Res>
    extends _$LivestockCopyWithImpl<$Res, _$LivestockImpl>
    implements _$$LivestockImplCopyWith<$Res> {
  __$$LivestockImplCopyWithImpl(
      _$LivestockImpl _value, $Res Function(_$LivestockImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? tagId = null,
    Object? species = null,
    Object? breed = null,
    Object? gender = null,
    Object? dateOfBirth = null,
    Object? healthStatus = null,
    Object? weight = freezed,
    Object? imageUrl = freezed,
    Object? notes = freezed,
    Object? lastVaccinationDate = null,
    Object? isPregnant = null,
    Object? expectedDeliveryDate = freezed,
    Object? isForSale = null,
    Object? salePrice = freezed,
  }) {
    return _then(_$LivestockImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      tagId: null == tagId
          ? _value.tagId
          : tagId // ignore: cast_nullable_to_non_nullable
              as String,
      species: null == species
          ? _value.species
          : species // ignore: cast_nullable_to_non_nullable
              as String,
      breed: null == breed
          ? _value.breed
          : breed // ignore: cast_nullable_to_non_nullable
              as String,
      gender: null == gender
          ? _value.gender
          : gender // ignore: cast_nullable_to_non_nullable
              as String,
      dateOfBirth: null == dateOfBirth
          ? _value.dateOfBirth
          : dateOfBirth // ignore: cast_nullable_to_non_nullable
              as DateTime,
      healthStatus: null == healthStatus
          ? _value.healthStatus
          : healthStatus // ignore: cast_nullable_to_non_nullable
              as String,
      weight: freezed == weight
          ? _value.weight
          : weight // ignore: cast_nullable_to_non_nullable
              as double?,
      imageUrl: freezed == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      lastVaccinationDate: null == lastVaccinationDate
          ? _value.lastVaccinationDate
          : lastVaccinationDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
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
    ));
  }
}

/// @nodoc

class _$LivestockImpl implements _Livestock {
  const _$LivestockImpl(
      {required this.id,
      required this.tagId,
      required this.species,
      required this.breed,
      required this.gender,
      required this.dateOfBirth,
      required this.healthStatus,
      this.weight,
      this.imageUrl,
      this.notes,
      required this.lastVaccinationDate,
      this.isPregnant = false,
      this.expectedDeliveryDate,
      this.isForSale = false,
      this.salePrice});

  @override
  final String id;
  @override
  final String tagId;
  @override
  final String species;
// e.g., Cattle, Sheep, Goat
  @override
  final String breed;
  @override
  final String gender;
  @override
  final DateTime dateOfBirth;
  @override
  final String healthStatus;
// e.g., Healthy, Sick, Quarantined
  @override
  final double? weight;
  @override
  final String? imageUrl;
  @override
  final String? notes;
  @override
  final DateTime lastVaccinationDate;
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
  String toString() {
    return 'Livestock(id: $id, tagId: $tagId, species: $species, breed: $breed, gender: $gender, dateOfBirth: $dateOfBirth, healthStatus: $healthStatus, weight: $weight, imageUrl: $imageUrl, notes: $notes, lastVaccinationDate: $lastVaccinationDate, isPregnant: $isPregnant, expectedDeliveryDate: $expectedDeliveryDate, isForSale: $isForSale, salePrice: $salePrice)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LivestockImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.tagId, tagId) || other.tagId == tagId) &&
            (identical(other.species, species) || other.species == species) &&
            (identical(other.breed, breed) || other.breed == breed) &&
            (identical(other.gender, gender) || other.gender == gender) &&
            (identical(other.dateOfBirth, dateOfBirth) ||
                other.dateOfBirth == dateOfBirth) &&
            (identical(other.healthStatus, healthStatus) ||
                other.healthStatus == healthStatus) &&
            (identical(other.weight, weight) || other.weight == weight) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.lastVaccinationDate, lastVaccinationDate) ||
                other.lastVaccinationDate == lastVaccinationDate) &&
            (identical(other.isPregnant, isPregnant) ||
                other.isPregnant == isPregnant) &&
            (identical(other.expectedDeliveryDate, expectedDeliveryDate) ||
                other.expectedDeliveryDate == expectedDeliveryDate) &&
            (identical(other.isForSale, isForSale) ||
                other.isForSale == isForSale) &&
            (identical(other.salePrice, salePrice) ||
                other.salePrice == salePrice));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      tagId,
      species,
      breed,
      gender,
      dateOfBirth,
      healthStatus,
      weight,
      imageUrl,
      notes,
      lastVaccinationDate,
      isPregnant,
      expectedDeliveryDate,
      isForSale,
      salePrice);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LivestockImplCopyWith<_$LivestockImpl> get copyWith =>
      __$$LivestockImplCopyWithImpl<_$LivestockImpl>(this, _$identity);
}

abstract class _Livestock implements Livestock {
  const factory _Livestock(
      {required final String id,
      required final String tagId,
      required final String species,
      required final String breed,
      required final String gender,
      required final DateTime dateOfBirth,
      required final String healthStatus,
      final double? weight,
      final String? imageUrl,
      final String? notes,
      required final DateTime lastVaccinationDate,
      final bool isPregnant,
      final DateTime? expectedDeliveryDate,
      final bool isForSale,
      final double? salePrice}) = _$LivestockImpl;

  @override
  String get id;
  @override
  String get tagId;
  @override
  String get species;
  @override // e.g., Cattle, Sheep, Goat
  String get breed;
  @override
  String get gender;
  @override
  DateTime get dateOfBirth;
  @override
  String get healthStatus;
  @override // e.g., Healthy, Sick, Quarantined
  double? get weight;
  @override
  String? get imageUrl;
  @override
  String? get notes;
  @override
  DateTime get lastVaccinationDate;
  @override
  bool get isPregnant;
  @override
  DateTime? get expectedDeliveryDate;
  @override
  bool get isForSale;
  @override
  double? get salePrice;
  @override
  @JsonKey(ignore: true)
  _$$LivestockImplCopyWith<_$LivestockImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
