// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'worker_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

WorkerModel _$WorkerModelFromJson(Map<String, dynamic> json) {
  return _WorkerModel.fromJson(json);
}

/// @nodoc
mixin _$WorkerModel {
  String get id => throw _privateConstructorUsedError;
  String get fullName => throw _privateConstructorUsedError;
  String get role => throw _privateConstructorUsedError;
  String get phoneNumber => throw _privateConstructorUsedError;
  bool get isActive => throw _privateConstructorUsedError;
  String? get imageUrl => throw _privateConstructorUsedError;
  DateTime? get joinedDate => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $WorkerModelCopyWith<WorkerModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WorkerModelCopyWith<$Res> {
  factory $WorkerModelCopyWith(
          WorkerModel value, $Res Function(WorkerModel) then) =
      _$WorkerModelCopyWithImpl<$Res, WorkerModel>;
  @useResult
  $Res call(
      {String id,
      String fullName,
      String role,
      String phoneNumber,
      bool isActive,
      String? imageUrl,
      DateTime? joinedDate});
}

/// @nodoc
class _$WorkerModelCopyWithImpl<$Res, $Val extends WorkerModel>
    implements $WorkerModelCopyWith<$Res> {
  _$WorkerModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? fullName = null,
    Object? role = null,
    Object? phoneNumber = null,
    Object? isActive = null,
    Object? imageUrl = freezed,
    Object? joinedDate = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      fullName: null == fullName
          ? _value.fullName
          : fullName // ignore: cast_nullable_to_non_nullable
              as String,
      role: null == role
          ? _value.role
          : role // ignore: cast_nullable_to_non_nullable
              as String,
      phoneNumber: null == phoneNumber
          ? _value.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      imageUrl: freezed == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      joinedDate: freezed == joinedDate
          ? _value.joinedDate
          : joinedDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$WorkerModelImplCopyWith<$Res>
    implements $WorkerModelCopyWith<$Res> {
  factory _$$WorkerModelImplCopyWith(
          _$WorkerModelImpl value, $Res Function(_$WorkerModelImpl) then) =
      __$$WorkerModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String fullName,
      String role,
      String phoneNumber,
      bool isActive,
      String? imageUrl,
      DateTime? joinedDate});
}

/// @nodoc
class __$$WorkerModelImplCopyWithImpl<$Res>
    extends _$WorkerModelCopyWithImpl<$Res, _$WorkerModelImpl>
    implements _$$WorkerModelImplCopyWith<$Res> {
  __$$WorkerModelImplCopyWithImpl(
      _$WorkerModelImpl _value, $Res Function(_$WorkerModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? fullName = null,
    Object? role = null,
    Object? phoneNumber = null,
    Object? isActive = null,
    Object? imageUrl = freezed,
    Object? joinedDate = freezed,
  }) {
    return _then(_$WorkerModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      fullName: null == fullName
          ? _value.fullName
          : fullName // ignore: cast_nullable_to_non_nullable
              as String,
      role: null == role
          ? _value.role
          : role // ignore: cast_nullable_to_non_nullable
              as String,
      phoneNumber: null == phoneNumber
          ? _value.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      imageUrl: freezed == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      joinedDate: freezed == joinedDate
          ? _value.joinedDate
          : joinedDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$WorkerModelImpl implements _WorkerModel {
  const _$WorkerModelImpl(
      {required this.id,
      required this.fullName,
      required this.role,
      required this.phoneNumber,
      required this.isActive,
      this.imageUrl,
      this.joinedDate});

  factory _$WorkerModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$WorkerModelImplFromJson(json);

  @override
  final String id;
  @override
  final String fullName;
  @override
  final String role;
  @override
  final String phoneNumber;
  @override
  final bool isActive;
  @override
  final String? imageUrl;
  @override
  final DateTime? joinedDate;

  @override
  String toString() {
    return 'WorkerModel(id: $id, fullName: $fullName, role: $role, phoneNumber: $phoneNumber, isActive: $isActive, imageUrl: $imageUrl, joinedDate: $joinedDate)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WorkerModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.fullName, fullName) ||
                other.fullName == fullName) &&
            (identical(other.role, role) || other.role == role) &&
            (identical(other.phoneNumber, phoneNumber) ||
                other.phoneNumber == phoneNumber) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl) &&
            (identical(other.joinedDate, joinedDate) ||
                other.joinedDate == joinedDate));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, fullName, role, phoneNumber,
      isActive, imageUrl, joinedDate);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$WorkerModelImplCopyWith<_$WorkerModelImpl> get copyWith =>
      __$$WorkerModelImplCopyWithImpl<_$WorkerModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WorkerModelImplToJson(
      this,
    );
  }
}

abstract class _WorkerModel implements WorkerModel {
  const factory _WorkerModel(
      {required final String id,
      required final String fullName,
      required final String role,
      required final String phoneNumber,
      required final bool isActive,
      final String? imageUrl,
      final DateTime? joinedDate}) = _$WorkerModelImpl;

  factory _WorkerModel.fromJson(Map<String, dynamic> json) =
      _$WorkerModelImpl.fromJson;

  @override
  String get id;
  @override
  String get fullName;
  @override
  String get role;
  @override
  String get phoneNumber;
  @override
  bool get isActive;
  @override
  String? get imageUrl;
  @override
  DateTime? get joinedDate;
  @override
  @JsonKey(ignore: true)
  _$$WorkerModelImplCopyWith<_$WorkerModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
