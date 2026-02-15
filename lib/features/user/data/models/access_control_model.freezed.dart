// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'access_control_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

AccessControlModel _$AccessControlModelFromJson(Map<String, dynamic> json) {
  return _AccessControlModel.fromJson(json);
}

/// @nodoc
mixin _$AccessControlModel {
  UserRole get role => throw _privateConstructorUsedError;
  Map<String, bool> get permissions => throw _privateConstructorUsedError;
  bool get isSuspended => throw _privateConstructorUsedError;
  bool get isDeleted => throw _privateConstructorUsedError;

  /// Serializes this AccessControlModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AccessControlModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AccessControlModelCopyWith<AccessControlModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AccessControlModelCopyWith<$Res> {
  factory $AccessControlModelCopyWith(
          AccessControlModel value, $Res Function(AccessControlModel) then) =
      _$AccessControlModelCopyWithImpl<$Res, AccessControlModel>;
  @useResult
  $Res call(
      {UserRole role,
      Map<String, bool> permissions,
      bool isSuspended,
      bool isDeleted});
}

/// @nodoc
class _$AccessControlModelCopyWithImpl<$Res, $Val extends AccessControlModel>
    implements $AccessControlModelCopyWith<$Res> {
  _$AccessControlModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AccessControlModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? role = null,
    Object? permissions = null,
    Object? isSuspended = null,
    Object? isDeleted = null,
  }) {
    return _then(_value.copyWith(
      role: null == role
          ? _value.role
          : role // ignore: cast_nullable_to_non_nullable
              as UserRole,
      permissions: null == permissions
          ? _value.permissions
          : permissions // ignore: cast_nullable_to_non_nullable
              as Map<String, bool>,
      isSuspended: null == isSuspended
          ? _value.isSuspended
          : isSuspended // ignore: cast_nullable_to_non_nullable
              as bool,
      isDeleted: null == isDeleted
          ? _value.isDeleted
          : isDeleted // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AccessControlModelImplCopyWith<$Res>
    implements $AccessControlModelCopyWith<$Res> {
  factory _$$AccessControlModelImplCopyWith(_$AccessControlModelImpl value,
          $Res Function(_$AccessControlModelImpl) then) =
      __$$AccessControlModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {UserRole role,
      Map<String, bool> permissions,
      bool isSuspended,
      bool isDeleted});
}

/// @nodoc
class __$$AccessControlModelImplCopyWithImpl<$Res>
    extends _$AccessControlModelCopyWithImpl<$Res, _$AccessControlModelImpl>
    implements _$$AccessControlModelImplCopyWith<$Res> {
  __$$AccessControlModelImplCopyWithImpl(_$AccessControlModelImpl _value,
      $Res Function(_$AccessControlModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of AccessControlModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? role = null,
    Object? permissions = null,
    Object? isSuspended = null,
    Object? isDeleted = null,
  }) {
    return _then(_$AccessControlModelImpl(
      role: null == role
          ? _value.role
          : role // ignore: cast_nullable_to_non_nullable
              as UserRole,
      permissions: null == permissions
          ? _value._permissions
          : permissions // ignore: cast_nullable_to_non_nullable
              as Map<String, bool>,
      isSuspended: null == isSuspended
          ? _value.isSuspended
          : isSuspended // ignore: cast_nullable_to_non_nullable
              as bool,
      isDeleted: null == isDeleted
          ? _value.isDeleted
          : isDeleted // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AccessControlModelImpl implements _AccessControlModel {
  const _$AccessControlModelImpl(
      {required this.role,
      final Map<String, bool> permissions = const {},
      this.isSuspended = false,
      this.isDeleted = false})
      : _permissions = permissions;

  factory _$AccessControlModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AccessControlModelImplFromJson(json);

  @override
  final UserRole role;
  final Map<String, bool> _permissions;
  @override
  @JsonKey()
  Map<String, bool> get permissions {
    if (_permissions is EqualUnmodifiableMapView) return _permissions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_permissions);
  }

  @override
  @JsonKey()
  final bool isSuspended;
  @override
  @JsonKey()
  final bool isDeleted;

  @override
  String toString() {
    return 'AccessControlModel(role: $role, permissions: $permissions, isSuspended: $isSuspended, isDeleted: $isDeleted)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AccessControlModelImpl &&
            (identical(other.role, role) || other.role == role) &&
            const DeepCollectionEquality()
                .equals(other._permissions, _permissions) &&
            (identical(other.isSuspended, isSuspended) ||
                other.isSuspended == isSuspended) &&
            (identical(other.isDeleted, isDeleted) ||
                other.isDeleted == isDeleted));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      role,
      const DeepCollectionEquality().hash(_permissions),
      isSuspended,
      isDeleted);

  /// Create a copy of AccessControlModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AccessControlModelImplCopyWith<_$AccessControlModelImpl> get copyWith =>
      __$$AccessControlModelImplCopyWithImpl<_$AccessControlModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AccessControlModelImplToJson(
      this,
    );
  }
}

abstract class _AccessControlModel implements AccessControlModel {
  const factory _AccessControlModel(
      {required final UserRole role,
      final Map<String, bool> permissions,
      final bool isSuspended,
      final bool isDeleted}) = _$AccessControlModelImpl;

  factory _AccessControlModel.fromJson(Map<String, dynamic> json) =
      _$AccessControlModelImpl.fromJson;

  @override
  UserRole get role;
  @override
  Map<String, bool> get permissions;
  @override
  bool get isSuspended;
  @override
  bool get isDeleted;

  /// Create a copy of AccessControlModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AccessControlModelImplCopyWith<_$AccessControlModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
