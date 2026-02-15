// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dependent_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

DependentModel _$DependentModelFromJson(Map<String, dynamic> json) {
  return _DependentModel.fromJson(json);
}

/// @nodoc
mixin _$DependentModel {
  String get name => throw _privateConstructorUsedError;
  DateTime get dob => throw _privateConstructorUsedError;
  String get gender => throw _privateConstructorUsedError;
  String get relation => throw _privateConstructorUsedError;

  /// Serializes this DependentModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DependentModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DependentModelCopyWith<DependentModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DependentModelCopyWith<$Res> {
  factory $DependentModelCopyWith(
          DependentModel value, $Res Function(DependentModel) then) =
      _$DependentModelCopyWithImpl<$Res, DependentModel>;
  @useResult
  $Res call({String name, DateTime dob, String gender, String relation});
}

/// @nodoc
class _$DependentModelCopyWithImpl<$Res, $Val extends DependentModel>
    implements $DependentModelCopyWith<$Res> {
  _$DependentModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DependentModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? dob = null,
    Object? gender = null,
    Object? relation = null,
  }) {
    return _then(_value.copyWith(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      dob: null == dob
          ? _value.dob
          : dob // ignore: cast_nullable_to_non_nullable
              as DateTime,
      gender: null == gender
          ? _value.gender
          : gender // ignore: cast_nullable_to_non_nullable
              as String,
      relation: null == relation
          ? _value.relation
          : relation // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DependentModelImplCopyWith<$Res>
    implements $DependentModelCopyWith<$Res> {
  factory _$$DependentModelImplCopyWith(_$DependentModelImpl value,
          $Res Function(_$DependentModelImpl) then) =
      __$$DependentModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String name, DateTime dob, String gender, String relation});
}

/// @nodoc
class __$$DependentModelImplCopyWithImpl<$Res>
    extends _$DependentModelCopyWithImpl<$Res, _$DependentModelImpl>
    implements _$$DependentModelImplCopyWith<$Res> {
  __$$DependentModelImplCopyWithImpl(
      _$DependentModelImpl _value, $Res Function(_$DependentModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of DependentModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? dob = null,
    Object? gender = null,
    Object? relation = null,
  }) {
    return _then(_$DependentModelImpl(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      dob: null == dob
          ? _value.dob
          : dob // ignore: cast_nullable_to_non_nullable
              as DateTime,
      gender: null == gender
          ? _value.gender
          : gender // ignore: cast_nullable_to_non_nullable
              as String,
      relation: null == relation
          ? _value.relation
          : relation // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DependentModelImpl implements _DependentModel {
  const _$DependentModelImpl(
      {required this.name,
      required this.dob,
      required this.gender,
      required this.relation});

  factory _$DependentModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$DependentModelImplFromJson(json);

  @override
  final String name;
  @override
  final DateTime dob;
  @override
  final String gender;
  @override
  final String relation;

  @override
  String toString() {
    return 'DependentModel(name: $name, dob: $dob, gender: $gender, relation: $relation)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DependentModelImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.dob, dob) || other.dob == dob) &&
            (identical(other.gender, gender) || other.gender == gender) &&
            (identical(other.relation, relation) ||
                other.relation == relation));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, name, dob, gender, relation);

  /// Create a copy of DependentModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DependentModelImplCopyWith<_$DependentModelImpl> get copyWith =>
      __$$DependentModelImplCopyWithImpl<_$DependentModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DependentModelImplToJson(
      this,
    );
  }
}

abstract class _DependentModel implements DependentModel {
  const factory _DependentModel(
      {required final String name,
      required final DateTime dob,
      required final String gender,
      required final String relation}) = _$DependentModelImpl;

  factory _DependentModel.fromJson(Map<String, dynamic> json) =
      _$DependentModelImpl.fromJson;

  @override
  String get name;
  @override
  DateTime get dob;
  @override
  String get gender;
  @override
  String get relation;

  /// Create a copy of DependentModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DependentModelImplCopyWith<_$DependentModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
