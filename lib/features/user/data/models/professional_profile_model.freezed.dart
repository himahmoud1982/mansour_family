// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'professional_profile_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ProfessionalProfileModel _$ProfessionalProfileModelFromJson(
    Map<String, dynamic> json) {
  return _ProfessionalProfileModel.fromJson(json);
}

/// @nodoc
mixin _$ProfessionalProfileModel {
  String? get jobTitle => throw _privateConstructorUsedError;
  String? get company => throw _privateConstructorUsedError;
  String? get phoneWork => throw _privateConstructorUsedError;
  bool get isPublic => throw _privateConstructorUsedError;

  /// Serializes this ProfessionalProfileModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ProfessionalProfileModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ProfessionalProfileModelCopyWith<ProfessionalProfileModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProfessionalProfileModelCopyWith<$Res> {
  factory $ProfessionalProfileModelCopyWith(ProfessionalProfileModel value,
          $Res Function(ProfessionalProfileModel) then) =
      _$ProfessionalProfileModelCopyWithImpl<$Res, ProfessionalProfileModel>;
  @useResult
  $Res call(
      {String? jobTitle, String? company, String? phoneWork, bool isPublic});
}

/// @nodoc
class _$ProfessionalProfileModelCopyWithImpl<$Res,
        $Val extends ProfessionalProfileModel>
    implements $ProfessionalProfileModelCopyWith<$Res> {
  _$ProfessionalProfileModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ProfessionalProfileModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? jobTitle = freezed,
    Object? company = freezed,
    Object? phoneWork = freezed,
    Object? isPublic = null,
  }) {
    return _then(_value.copyWith(
      jobTitle: freezed == jobTitle
          ? _value.jobTitle
          : jobTitle // ignore: cast_nullable_to_non_nullable
              as String?,
      company: freezed == company
          ? _value.company
          : company // ignore: cast_nullable_to_non_nullable
              as String?,
      phoneWork: freezed == phoneWork
          ? _value.phoneWork
          : phoneWork // ignore: cast_nullable_to_non_nullable
              as String?,
      isPublic: null == isPublic
          ? _value.isPublic
          : isPublic // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ProfessionalProfileModelImplCopyWith<$Res>
    implements $ProfessionalProfileModelCopyWith<$Res> {
  factory _$$ProfessionalProfileModelImplCopyWith(
          _$ProfessionalProfileModelImpl value,
          $Res Function(_$ProfessionalProfileModelImpl) then) =
      __$$ProfessionalProfileModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? jobTitle, String? company, String? phoneWork, bool isPublic});
}

/// @nodoc
class __$$ProfessionalProfileModelImplCopyWithImpl<$Res>
    extends _$ProfessionalProfileModelCopyWithImpl<$Res,
        _$ProfessionalProfileModelImpl>
    implements _$$ProfessionalProfileModelImplCopyWith<$Res> {
  __$$ProfessionalProfileModelImplCopyWithImpl(
      _$ProfessionalProfileModelImpl _value,
      $Res Function(_$ProfessionalProfileModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of ProfessionalProfileModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? jobTitle = freezed,
    Object? company = freezed,
    Object? phoneWork = freezed,
    Object? isPublic = null,
  }) {
    return _then(_$ProfessionalProfileModelImpl(
      jobTitle: freezed == jobTitle
          ? _value.jobTitle
          : jobTitle // ignore: cast_nullable_to_non_nullable
              as String?,
      company: freezed == company
          ? _value.company
          : company // ignore: cast_nullable_to_non_nullable
              as String?,
      phoneWork: freezed == phoneWork
          ? _value.phoneWork
          : phoneWork // ignore: cast_nullable_to_non_nullable
              as String?,
      isPublic: null == isPublic
          ? _value.isPublic
          : isPublic // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ProfessionalProfileModelImpl implements _ProfessionalProfileModel {
  const _$ProfessionalProfileModelImpl(
      {this.jobTitle, this.company, this.phoneWork, this.isPublic = false});

  factory _$ProfessionalProfileModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProfessionalProfileModelImplFromJson(json);

  @override
  final String? jobTitle;
  @override
  final String? company;
  @override
  final String? phoneWork;
  @override
  @JsonKey()
  final bool isPublic;

  @override
  String toString() {
    return 'ProfessionalProfileModel(jobTitle: $jobTitle, company: $company, phoneWork: $phoneWork, isPublic: $isPublic)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProfessionalProfileModelImpl &&
            (identical(other.jobTitle, jobTitle) ||
                other.jobTitle == jobTitle) &&
            (identical(other.company, company) || other.company == company) &&
            (identical(other.phoneWork, phoneWork) ||
                other.phoneWork == phoneWork) &&
            (identical(other.isPublic, isPublic) ||
                other.isPublic == isPublic));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, jobTitle, company, phoneWork, isPublic);

  /// Create a copy of ProfessionalProfileModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ProfessionalProfileModelImplCopyWith<_$ProfessionalProfileModelImpl>
      get copyWith => __$$ProfessionalProfileModelImplCopyWithImpl<
          _$ProfessionalProfileModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ProfessionalProfileModelImplToJson(
      this,
    );
  }
}

abstract class _ProfessionalProfileModel implements ProfessionalProfileModel {
  const factory _ProfessionalProfileModel(
      {final String? jobTitle,
      final String? company,
      final String? phoneWork,
      final bool isPublic}) = _$ProfessionalProfileModelImpl;

  factory _ProfessionalProfileModel.fromJson(Map<String, dynamic> json) =
      _$ProfessionalProfileModelImpl.fromJson;

  @override
  String? get jobTitle;
  @override
  String? get company;
  @override
  String? get phoneWork;
  @override
  bool get isPublic;

  /// Create a copy of ProfessionalProfileModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ProfessionalProfileModelImplCopyWith<_$ProfessionalProfileModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
