// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'system_meta_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SystemMetaModel _$SystemMetaModelFromJson(Map<String, dynamic> json) {
  return _SystemMetaModel.fromJson(json);
}

/// @nodoc
mixin _$SystemMetaModel {
  String get qrCode =>
      throw _privateConstructorUsedError; // Fixed QR code ID for user
  List<String> get badges =>
      throw _privateConstructorUsedError; // Achievement badges
  @TimestampConverter()
  DateTime? get termsAcceptedAt => throw _privateConstructorUsedError;
  @TimestampConverter()
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @TimestampConverter()
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this SystemMetaModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SystemMetaModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SystemMetaModelCopyWith<SystemMetaModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SystemMetaModelCopyWith<$Res> {
  factory $SystemMetaModelCopyWith(
          SystemMetaModel value, $Res Function(SystemMetaModel) then) =
      _$SystemMetaModelCopyWithImpl<$Res, SystemMetaModel>;
  @useResult
  $Res call(
      {String qrCode,
      List<String> badges,
      @TimestampConverter() DateTime? termsAcceptedAt,
      @TimestampConverter() DateTime? createdAt,
      @TimestampConverter() DateTime? updatedAt});
}

/// @nodoc
class _$SystemMetaModelCopyWithImpl<$Res, $Val extends SystemMetaModel>
    implements $SystemMetaModelCopyWith<$Res> {
  _$SystemMetaModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SystemMetaModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? qrCode = null,
    Object? badges = null,
    Object? termsAcceptedAt = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      qrCode: null == qrCode
          ? _value.qrCode
          : qrCode // ignore: cast_nullable_to_non_nullable
              as String,
      badges: null == badges
          ? _value.badges
          : badges // ignore: cast_nullable_to_non_nullable
              as List<String>,
      termsAcceptedAt: freezed == termsAcceptedAt
          ? _value.termsAcceptedAt
          : termsAcceptedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SystemMetaModelImplCopyWith<$Res>
    implements $SystemMetaModelCopyWith<$Res> {
  factory _$$SystemMetaModelImplCopyWith(_$SystemMetaModelImpl value,
          $Res Function(_$SystemMetaModelImpl) then) =
      __$$SystemMetaModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String qrCode,
      List<String> badges,
      @TimestampConverter() DateTime? termsAcceptedAt,
      @TimestampConverter() DateTime? createdAt,
      @TimestampConverter() DateTime? updatedAt});
}

/// @nodoc
class __$$SystemMetaModelImplCopyWithImpl<$Res>
    extends _$SystemMetaModelCopyWithImpl<$Res, _$SystemMetaModelImpl>
    implements _$$SystemMetaModelImplCopyWith<$Res> {
  __$$SystemMetaModelImplCopyWithImpl(
      _$SystemMetaModelImpl _value, $Res Function(_$SystemMetaModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of SystemMetaModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? qrCode = null,
    Object? badges = null,
    Object? termsAcceptedAt = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$SystemMetaModelImpl(
      qrCode: null == qrCode
          ? _value.qrCode
          : qrCode // ignore: cast_nullable_to_non_nullable
              as String,
      badges: null == badges
          ? _value._badges
          : badges // ignore: cast_nullable_to_non_nullable
              as List<String>,
      termsAcceptedAt: freezed == termsAcceptedAt
          ? _value.termsAcceptedAt
          : termsAcceptedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SystemMetaModelImpl implements _SystemMetaModel {
  const _$SystemMetaModelImpl(
      {required this.qrCode,
      final List<String> badges = const [],
      @TimestampConverter() this.termsAcceptedAt,
      @TimestampConverter() this.createdAt,
      @TimestampConverter() this.updatedAt})
      : _badges = badges;

  factory _$SystemMetaModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$SystemMetaModelImplFromJson(json);

  @override
  final String qrCode;
// Fixed QR code ID for user
  final List<String> _badges;
// Fixed QR code ID for user
  @override
  @JsonKey()
  List<String> get badges {
    if (_badges is EqualUnmodifiableListView) return _badges;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_badges);
  }

// Achievement badges
  @override
  @TimestampConverter()
  final DateTime? termsAcceptedAt;
  @override
  @TimestampConverter()
  final DateTime? createdAt;
  @override
  @TimestampConverter()
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'SystemMetaModel(qrCode: $qrCode, badges: $badges, termsAcceptedAt: $termsAcceptedAt, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SystemMetaModelImpl &&
            (identical(other.qrCode, qrCode) || other.qrCode == qrCode) &&
            const DeepCollectionEquality().equals(other._badges, _badges) &&
            (identical(other.termsAcceptedAt, termsAcceptedAt) ||
                other.termsAcceptedAt == termsAcceptedAt) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      qrCode,
      const DeepCollectionEquality().hash(_badges),
      termsAcceptedAt,
      createdAt,
      updatedAt);

  /// Create a copy of SystemMetaModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SystemMetaModelImplCopyWith<_$SystemMetaModelImpl> get copyWith =>
      __$$SystemMetaModelImplCopyWithImpl<_$SystemMetaModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SystemMetaModelImplToJson(
      this,
    );
  }
}

abstract class _SystemMetaModel implements SystemMetaModel {
  const factory _SystemMetaModel(
      {required final String qrCode,
      final List<String> badges,
      @TimestampConverter() final DateTime? termsAcceptedAt,
      @TimestampConverter() final DateTime? createdAt,
      @TimestampConverter() final DateTime? updatedAt}) = _$SystemMetaModelImpl;

  factory _SystemMetaModel.fromJson(Map<String, dynamic> json) =
      _$SystemMetaModelImpl.fromJson;

  @override
  String get qrCode; // Fixed QR code ID for user
  @override
  List<String> get badges; // Achievement badges
  @override
  @TimestampConverter()
  DateTime? get termsAcceptedAt;
  @override
  @TimestampConverter()
  DateTime? get createdAt;
  @override
  @TimestampConverter()
  DateTime? get updatedAt;

  /// Create a copy of SystemMetaModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SystemMetaModelImplCopyWith<_$SystemMetaModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
