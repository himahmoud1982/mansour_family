// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'family_profile_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

FamilyProfileModel _$FamilyProfileModelFromJson(Map<String, dynamic> json) {
  return _FamilyProfileModel.fromJson(json);
}

/// @nodoc
mixin _$FamilyProfileModel {
  String? get parentId =>
      throw _privateConstructorUsedError; // UID of father (null if root/founder)
  MaritalStatus get maritalStatus => throw _privateConstructorUsedError;
  String? get wifeName => throw _privateConstructorUsedError; // Private field
  List<DependentModel> get dependents => throw _privateConstructorUsedError;

  /// Serializes this FamilyProfileModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FamilyProfileModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FamilyProfileModelCopyWith<FamilyProfileModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FamilyProfileModelCopyWith<$Res> {
  factory $FamilyProfileModelCopyWith(
          FamilyProfileModel value, $Res Function(FamilyProfileModel) then) =
      _$FamilyProfileModelCopyWithImpl<$Res, FamilyProfileModel>;
  @useResult
  $Res call(
      {String? parentId,
      MaritalStatus maritalStatus,
      String? wifeName,
      List<DependentModel> dependents});
}

/// @nodoc
class _$FamilyProfileModelCopyWithImpl<$Res, $Val extends FamilyProfileModel>
    implements $FamilyProfileModelCopyWith<$Res> {
  _$FamilyProfileModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FamilyProfileModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? parentId = freezed,
    Object? maritalStatus = null,
    Object? wifeName = freezed,
    Object? dependents = null,
  }) {
    return _then(_value.copyWith(
      parentId: freezed == parentId
          ? _value.parentId
          : parentId // ignore: cast_nullable_to_non_nullable
              as String?,
      maritalStatus: null == maritalStatus
          ? _value.maritalStatus
          : maritalStatus // ignore: cast_nullable_to_non_nullable
              as MaritalStatus,
      wifeName: freezed == wifeName
          ? _value.wifeName
          : wifeName // ignore: cast_nullable_to_non_nullable
              as String?,
      dependents: null == dependents
          ? _value.dependents
          : dependents // ignore: cast_nullable_to_non_nullable
              as List<DependentModel>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$FamilyProfileModelImplCopyWith<$Res>
    implements $FamilyProfileModelCopyWith<$Res> {
  factory _$$FamilyProfileModelImplCopyWith(_$FamilyProfileModelImpl value,
          $Res Function(_$FamilyProfileModelImpl) then) =
      __$$FamilyProfileModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? parentId,
      MaritalStatus maritalStatus,
      String? wifeName,
      List<DependentModel> dependents});
}

/// @nodoc
class __$$FamilyProfileModelImplCopyWithImpl<$Res>
    extends _$FamilyProfileModelCopyWithImpl<$Res, _$FamilyProfileModelImpl>
    implements _$$FamilyProfileModelImplCopyWith<$Res> {
  __$$FamilyProfileModelImplCopyWithImpl(_$FamilyProfileModelImpl _value,
      $Res Function(_$FamilyProfileModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of FamilyProfileModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? parentId = freezed,
    Object? maritalStatus = null,
    Object? wifeName = freezed,
    Object? dependents = null,
  }) {
    return _then(_$FamilyProfileModelImpl(
      parentId: freezed == parentId
          ? _value.parentId
          : parentId // ignore: cast_nullable_to_non_nullable
              as String?,
      maritalStatus: null == maritalStatus
          ? _value.maritalStatus
          : maritalStatus // ignore: cast_nullable_to_non_nullable
              as MaritalStatus,
      wifeName: freezed == wifeName
          ? _value.wifeName
          : wifeName // ignore: cast_nullable_to_non_nullable
              as String?,
      dependents: null == dependents
          ? _value._dependents
          : dependents // ignore: cast_nullable_to_non_nullable
              as List<DependentModel>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$FamilyProfileModelImpl implements _FamilyProfileModel {
  const _$FamilyProfileModelImpl(
      {this.parentId,
      required this.maritalStatus,
      this.wifeName,
      final List<DependentModel> dependents = const []})
      : _dependents = dependents;

  factory _$FamilyProfileModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$FamilyProfileModelImplFromJson(json);

  @override
  final String? parentId;
// UID of father (null if root/founder)
  @override
  final MaritalStatus maritalStatus;
  @override
  final String? wifeName;
// Private field
  final List<DependentModel> _dependents;
// Private field
  @override
  @JsonKey()
  List<DependentModel> get dependents {
    if (_dependents is EqualUnmodifiableListView) return _dependents;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_dependents);
  }

  @override
  String toString() {
    return 'FamilyProfileModel(parentId: $parentId, maritalStatus: $maritalStatus, wifeName: $wifeName, dependents: $dependents)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FamilyProfileModelImpl &&
            (identical(other.parentId, parentId) ||
                other.parentId == parentId) &&
            (identical(other.maritalStatus, maritalStatus) ||
                other.maritalStatus == maritalStatus) &&
            (identical(other.wifeName, wifeName) ||
                other.wifeName == wifeName) &&
            const DeepCollectionEquality()
                .equals(other._dependents, _dependents));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, parentId, maritalStatus,
      wifeName, const DeepCollectionEquality().hash(_dependents));

  /// Create a copy of FamilyProfileModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FamilyProfileModelImplCopyWith<_$FamilyProfileModelImpl> get copyWith =>
      __$$FamilyProfileModelImplCopyWithImpl<_$FamilyProfileModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FamilyProfileModelImplToJson(
      this,
    );
  }
}

abstract class _FamilyProfileModel implements FamilyProfileModel {
  const factory _FamilyProfileModel(
      {final String? parentId,
      required final MaritalStatus maritalStatus,
      final String? wifeName,
      final List<DependentModel> dependents}) = _$FamilyProfileModelImpl;

  factory _FamilyProfileModel.fromJson(Map<String, dynamic> json) =
      _$FamilyProfileModelImpl.fromJson;

  @override
  String? get parentId; // UID of father (null if root/founder)
  @override
  MaritalStatus get maritalStatus;
  @override
  String? get wifeName; // Private field
  @override
  List<DependentModel> get dependents;

  /// Create a copy of FamilyProfileModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FamilyProfileModelImplCopyWith<_$FamilyProfileModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
