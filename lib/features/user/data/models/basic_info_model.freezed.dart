// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'basic_info_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

BasicInfoModel _$BasicInfoModelFromJson(Map<String, dynamic> json) {
  return _BasicInfoModel.fromJson(json);
}

/// @nodoc
mixin _$BasicInfoModel {
  MultilingualNameModel get fullName => throw _privateConstructorUsedError;
  String get phone => throw _privateConstructorUsedError;
  String? get email => throw _privateConstructorUsedError;
  String? get address => throw _privateConstructorUsedError;
  String? get avatarUrl => throw _privateConstructorUsedError;

  /// Serializes this BasicInfoModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of BasicInfoModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BasicInfoModelCopyWith<BasicInfoModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BasicInfoModelCopyWith<$Res> {
  factory $BasicInfoModelCopyWith(
          BasicInfoModel value, $Res Function(BasicInfoModel) then) =
      _$BasicInfoModelCopyWithImpl<$Res, BasicInfoModel>;
  @useResult
  $Res call(
      {MultilingualNameModel fullName,
      String phone,
      String? email,
      String? address,
      String? avatarUrl});

  $MultilingualNameModelCopyWith<$Res> get fullName;
}

/// @nodoc
class _$BasicInfoModelCopyWithImpl<$Res, $Val extends BasicInfoModel>
    implements $BasicInfoModelCopyWith<$Res> {
  _$BasicInfoModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BasicInfoModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fullName = null,
    Object? phone = null,
    Object? email = freezed,
    Object? address = freezed,
    Object? avatarUrl = freezed,
  }) {
    return _then(_value.copyWith(
      fullName: null == fullName
          ? _value.fullName
          : fullName // ignore: cast_nullable_to_non_nullable
              as MultilingualNameModel,
      phone: null == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String,
      email: freezed == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      address: freezed == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
      avatarUrl: freezed == avatarUrl
          ? _value.avatarUrl
          : avatarUrl // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }

  /// Create a copy of BasicInfoModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $MultilingualNameModelCopyWith<$Res> get fullName {
    return $MultilingualNameModelCopyWith<$Res>(_value.fullName, (value) {
      return _then(_value.copyWith(fullName: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$BasicInfoModelImplCopyWith<$Res>
    implements $BasicInfoModelCopyWith<$Res> {
  factory _$$BasicInfoModelImplCopyWith(_$BasicInfoModelImpl value,
          $Res Function(_$BasicInfoModelImpl) then) =
      __$$BasicInfoModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {MultilingualNameModel fullName,
      String phone,
      String? email,
      String? address,
      String? avatarUrl});

  @override
  $MultilingualNameModelCopyWith<$Res> get fullName;
}

/// @nodoc
class __$$BasicInfoModelImplCopyWithImpl<$Res>
    extends _$BasicInfoModelCopyWithImpl<$Res, _$BasicInfoModelImpl>
    implements _$$BasicInfoModelImplCopyWith<$Res> {
  __$$BasicInfoModelImplCopyWithImpl(
      _$BasicInfoModelImpl _value, $Res Function(_$BasicInfoModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of BasicInfoModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fullName = null,
    Object? phone = null,
    Object? email = freezed,
    Object? address = freezed,
    Object? avatarUrl = freezed,
  }) {
    return _then(_$BasicInfoModelImpl(
      fullName: null == fullName
          ? _value.fullName
          : fullName // ignore: cast_nullable_to_non_nullable
              as MultilingualNameModel,
      phone: null == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String,
      email: freezed == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      address: freezed == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
      avatarUrl: freezed == avatarUrl
          ? _value.avatarUrl
          : avatarUrl // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$BasicInfoModelImpl implements _BasicInfoModel {
  const _$BasicInfoModelImpl(
      {required this.fullName,
      required this.phone,
      this.email,
      this.address,
      this.avatarUrl});

  factory _$BasicInfoModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$BasicInfoModelImplFromJson(json);

  @override
  final MultilingualNameModel fullName;
  @override
  final String phone;
  @override
  final String? email;
  @override
  final String? address;
  @override
  final String? avatarUrl;

  @override
  String toString() {
    return 'BasicInfoModel(fullName: $fullName, phone: $phone, email: $email, address: $address, avatarUrl: $avatarUrl)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BasicInfoModelImpl &&
            (identical(other.fullName, fullName) ||
                other.fullName == fullName) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.avatarUrl, avatarUrl) ||
                other.avatarUrl == avatarUrl));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, fullName, phone, email, address, avatarUrl);

  /// Create a copy of BasicInfoModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BasicInfoModelImplCopyWith<_$BasicInfoModelImpl> get copyWith =>
      __$$BasicInfoModelImplCopyWithImpl<_$BasicInfoModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BasicInfoModelImplToJson(
      this,
    );
  }
}

abstract class _BasicInfoModel implements BasicInfoModel {
  const factory _BasicInfoModel(
      {required final MultilingualNameModel fullName,
      required final String phone,
      final String? email,
      final String? address,
      final String? avatarUrl}) = _$BasicInfoModelImpl;

  factory _BasicInfoModel.fromJson(Map<String, dynamic> json) =
      _$BasicInfoModelImpl.fromJson;

  @override
  MultilingualNameModel get fullName;
  @override
  String get phone;
  @override
  String? get email;
  @override
  String? get address;
  @override
  String? get avatarUrl;

  /// Create a copy of BasicInfoModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BasicInfoModelImplCopyWith<_$BasicInfoModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
