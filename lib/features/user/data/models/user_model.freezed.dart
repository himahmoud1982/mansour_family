// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

UserModel _$UserModelFromJson(Map<String, dynamic> json) {
  return _UserModel.fromJson(json);
}

/// @nodoc
mixin _$UserModel {
  String get uid => throw _privateConstructorUsedError;
  BasicInfoModel get basicInfo => throw _privateConstructorUsedError;
  FamilyProfileModel get familyProfile => throw _privateConstructorUsedError;
  ProfessionalProfileModel get professionalProfile =>
      throw _privateConstructorUsedError;
  MedicalProfileModel get medicalProfile => throw _privateConstructorUsedError;
  AccessControlModel get accessControl => throw _privateConstructorUsedError;
  SystemMetaModel get systemMeta => throw _privateConstructorUsedError;

  /// Serializes this UserModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UserModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserModelCopyWith<UserModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserModelCopyWith<$Res> {
  factory $UserModelCopyWith(UserModel value, $Res Function(UserModel) then) =
      _$UserModelCopyWithImpl<$Res, UserModel>;
  @useResult
  $Res call(
      {String uid,
      BasicInfoModel basicInfo,
      FamilyProfileModel familyProfile,
      ProfessionalProfileModel professionalProfile,
      MedicalProfileModel medicalProfile,
      AccessControlModel accessControl,
      SystemMetaModel systemMeta});

  $BasicInfoModelCopyWith<$Res> get basicInfo;
  $FamilyProfileModelCopyWith<$Res> get familyProfile;
  $ProfessionalProfileModelCopyWith<$Res> get professionalProfile;
  $MedicalProfileModelCopyWith<$Res> get medicalProfile;
  $AccessControlModelCopyWith<$Res> get accessControl;
  $SystemMetaModelCopyWith<$Res> get systemMeta;
}

/// @nodoc
class _$UserModelCopyWithImpl<$Res, $Val extends UserModel>
    implements $UserModelCopyWith<$Res> {
  _$UserModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UserModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? uid = null,
    Object? basicInfo = null,
    Object? familyProfile = null,
    Object? professionalProfile = null,
    Object? medicalProfile = null,
    Object? accessControl = null,
    Object? systemMeta = null,
  }) {
    return _then(_value.copyWith(
      uid: null == uid
          ? _value.uid
          : uid // ignore: cast_nullable_to_non_nullable
              as String,
      basicInfo: null == basicInfo
          ? _value.basicInfo
          : basicInfo // ignore: cast_nullable_to_non_nullable
              as BasicInfoModel,
      familyProfile: null == familyProfile
          ? _value.familyProfile
          : familyProfile // ignore: cast_nullable_to_non_nullable
              as FamilyProfileModel,
      professionalProfile: null == professionalProfile
          ? _value.professionalProfile
          : professionalProfile // ignore: cast_nullable_to_non_nullable
              as ProfessionalProfileModel,
      medicalProfile: null == medicalProfile
          ? _value.medicalProfile
          : medicalProfile // ignore: cast_nullable_to_non_nullable
              as MedicalProfileModel,
      accessControl: null == accessControl
          ? _value.accessControl
          : accessControl // ignore: cast_nullable_to_non_nullable
              as AccessControlModel,
      systemMeta: null == systemMeta
          ? _value.systemMeta
          : systemMeta // ignore: cast_nullable_to_non_nullable
              as SystemMetaModel,
    ) as $Val);
  }

  /// Create a copy of UserModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $BasicInfoModelCopyWith<$Res> get basicInfo {
    return $BasicInfoModelCopyWith<$Res>(_value.basicInfo, (value) {
      return _then(_value.copyWith(basicInfo: value) as $Val);
    });
  }

  /// Create a copy of UserModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FamilyProfileModelCopyWith<$Res> get familyProfile {
    return $FamilyProfileModelCopyWith<$Res>(_value.familyProfile, (value) {
      return _then(_value.copyWith(familyProfile: value) as $Val);
    });
  }

  /// Create a copy of UserModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ProfessionalProfileModelCopyWith<$Res> get professionalProfile {
    return $ProfessionalProfileModelCopyWith<$Res>(_value.professionalProfile,
        (value) {
      return _then(_value.copyWith(professionalProfile: value) as $Val);
    });
  }

  /// Create a copy of UserModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $MedicalProfileModelCopyWith<$Res> get medicalProfile {
    return $MedicalProfileModelCopyWith<$Res>(_value.medicalProfile, (value) {
      return _then(_value.copyWith(medicalProfile: value) as $Val);
    });
  }

  /// Create a copy of UserModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AccessControlModelCopyWith<$Res> get accessControl {
    return $AccessControlModelCopyWith<$Res>(_value.accessControl, (value) {
      return _then(_value.copyWith(accessControl: value) as $Val);
    });
  }

  /// Create a copy of UserModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SystemMetaModelCopyWith<$Res> get systemMeta {
    return $SystemMetaModelCopyWith<$Res>(_value.systemMeta, (value) {
      return _then(_value.copyWith(systemMeta: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$UserModelImplCopyWith<$Res>
    implements $UserModelCopyWith<$Res> {
  factory _$$UserModelImplCopyWith(
          _$UserModelImpl value, $Res Function(_$UserModelImpl) then) =
      __$$UserModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String uid,
      BasicInfoModel basicInfo,
      FamilyProfileModel familyProfile,
      ProfessionalProfileModel professionalProfile,
      MedicalProfileModel medicalProfile,
      AccessControlModel accessControl,
      SystemMetaModel systemMeta});

  @override
  $BasicInfoModelCopyWith<$Res> get basicInfo;
  @override
  $FamilyProfileModelCopyWith<$Res> get familyProfile;
  @override
  $ProfessionalProfileModelCopyWith<$Res> get professionalProfile;
  @override
  $MedicalProfileModelCopyWith<$Res> get medicalProfile;
  @override
  $AccessControlModelCopyWith<$Res> get accessControl;
  @override
  $SystemMetaModelCopyWith<$Res> get systemMeta;
}

/// @nodoc
class __$$UserModelImplCopyWithImpl<$Res>
    extends _$UserModelCopyWithImpl<$Res, _$UserModelImpl>
    implements _$$UserModelImplCopyWith<$Res> {
  __$$UserModelImplCopyWithImpl(
      _$UserModelImpl _value, $Res Function(_$UserModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of UserModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? uid = null,
    Object? basicInfo = null,
    Object? familyProfile = null,
    Object? professionalProfile = null,
    Object? medicalProfile = null,
    Object? accessControl = null,
    Object? systemMeta = null,
  }) {
    return _then(_$UserModelImpl(
      uid: null == uid
          ? _value.uid
          : uid // ignore: cast_nullable_to_non_nullable
              as String,
      basicInfo: null == basicInfo
          ? _value.basicInfo
          : basicInfo // ignore: cast_nullable_to_non_nullable
              as BasicInfoModel,
      familyProfile: null == familyProfile
          ? _value.familyProfile
          : familyProfile // ignore: cast_nullable_to_non_nullable
              as FamilyProfileModel,
      professionalProfile: null == professionalProfile
          ? _value.professionalProfile
          : professionalProfile // ignore: cast_nullable_to_non_nullable
              as ProfessionalProfileModel,
      medicalProfile: null == medicalProfile
          ? _value.medicalProfile
          : medicalProfile // ignore: cast_nullable_to_non_nullable
              as MedicalProfileModel,
      accessControl: null == accessControl
          ? _value.accessControl
          : accessControl // ignore: cast_nullable_to_non_nullable
              as AccessControlModel,
      systemMeta: null == systemMeta
          ? _value.systemMeta
          : systemMeta // ignore: cast_nullable_to_non_nullable
              as SystemMetaModel,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UserModelImpl implements _UserModel {
  const _$UserModelImpl(
      {required this.uid,
      required this.basicInfo,
      required this.familyProfile,
      required this.professionalProfile,
      required this.medicalProfile,
      required this.accessControl,
      required this.systemMeta});

  factory _$UserModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserModelImplFromJson(json);

  @override
  final String uid;
  @override
  final BasicInfoModel basicInfo;
  @override
  final FamilyProfileModel familyProfile;
  @override
  final ProfessionalProfileModel professionalProfile;
  @override
  final MedicalProfileModel medicalProfile;
  @override
  final AccessControlModel accessControl;
  @override
  final SystemMetaModel systemMeta;

  @override
  String toString() {
    return 'UserModel(uid: $uid, basicInfo: $basicInfo, familyProfile: $familyProfile, professionalProfile: $professionalProfile, medicalProfile: $medicalProfile, accessControl: $accessControl, systemMeta: $systemMeta)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserModelImpl &&
            (identical(other.uid, uid) || other.uid == uid) &&
            (identical(other.basicInfo, basicInfo) ||
                other.basicInfo == basicInfo) &&
            (identical(other.familyProfile, familyProfile) ||
                other.familyProfile == familyProfile) &&
            (identical(other.professionalProfile, professionalProfile) ||
                other.professionalProfile == professionalProfile) &&
            (identical(other.medicalProfile, medicalProfile) ||
                other.medicalProfile == medicalProfile) &&
            (identical(other.accessControl, accessControl) ||
                other.accessControl == accessControl) &&
            (identical(other.systemMeta, systemMeta) ||
                other.systemMeta == systemMeta));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, uid, basicInfo, familyProfile,
      professionalProfile, medicalProfile, accessControl, systemMeta);

  /// Create a copy of UserModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserModelImplCopyWith<_$UserModelImpl> get copyWith =>
      __$$UserModelImplCopyWithImpl<_$UserModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserModelImplToJson(
      this,
    );
  }
}

abstract class _UserModel implements UserModel {
  const factory _UserModel(
      {required final String uid,
      required final BasicInfoModel basicInfo,
      required final FamilyProfileModel familyProfile,
      required final ProfessionalProfileModel professionalProfile,
      required final MedicalProfileModel medicalProfile,
      required final AccessControlModel accessControl,
      required final SystemMetaModel systemMeta}) = _$UserModelImpl;

  factory _UserModel.fromJson(Map<String, dynamic> json) =
      _$UserModelImpl.fromJson;

  @override
  String get uid;
  @override
  BasicInfoModel get basicInfo;
  @override
  FamilyProfileModel get familyProfile;
  @override
  ProfessionalProfileModel get professionalProfile;
  @override
  MedicalProfileModel get medicalProfile;
  @override
  AccessControlModel get accessControl;
  @override
  SystemMetaModel get systemMeta;

  /// Create a copy of UserModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserModelImplCopyWith<_$UserModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
