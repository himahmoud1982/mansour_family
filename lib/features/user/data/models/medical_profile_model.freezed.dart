// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'medical_profile_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

MedicalProfileModel _$MedicalProfileModelFromJson(Map<String, dynamic> json) {
  return _MedicalProfileModel.fromJson(json);
}

/// @nodoc
mixin _$MedicalProfileModel {
  BloodType? get bloodType => throw _privateConstructorUsedError;
  bool get isDonor => throw _privateConstructorUsedError;
  String? get emergencyContact => throw _privateConstructorUsedError;
  bool get canDonatePlatelets => throw _privateConstructorUsedError;

  /// Serializes this MedicalProfileModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MedicalProfileModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MedicalProfileModelCopyWith<MedicalProfileModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MedicalProfileModelCopyWith<$Res> {
  factory $MedicalProfileModelCopyWith(
          MedicalProfileModel value, $Res Function(MedicalProfileModel) then) =
      _$MedicalProfileModelCopyWithImpl<$Res, MedicalProfileModel>;
  @useResult
  $Res call(
      {BloodType? bloodType,
      bool isDonor,
      String? emergencyContact,
      bool canDonatePlatelets});
}

/// @nodoc
class _$MedicalProfileModelCopyWithImpl<$Res, $Val extends MedicalProfileModel>
    implements $MedicalProfileModelCopyWith<$Res> {
  _$MedicalProfileModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MedicalProfileModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? bloodType = freezed,
    Object? isDonor = null,
    Object? emergencyContact = freezed,
    Object? canDonatePlatelets = null,
  }) {
    return _then(_value.copyWith(
      bloodType: freezed == bloodType
          ? _value.bloodType
          : bloodType // ignore: cast_nullable_to_non_nullable
              as BloodType?,
      isDonor: null == isDonor
          ? _value.isDonor
          : isDonor // ignore: cast_nullable_to_non_nullable
              as bool,
      emergencyContact: freezed == emergencyContact
          ? _value.emergencyContact
          : emergencyContact // ignore: cast_nullable_to_non_nullable
              as String?,
      canDonatePlatelets: null == canDonatePlatelets
          ? _value.canDonatePlatelets
          : canDonatePlatelets // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MedicalProfileModelImplCopyWith<$Res>
    implements $MedicalProfileModelCopyWith<$Res> {
  factory _$$MedicalProfileModelImplCopyWith(_$MedicalProfileModelImpl value,
          $Res Function(_$MedicalProfileModelImpl) then) =
      __$$MedicalProfileModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {BloodType? bloodType,
      bool isDonor,
      String? emergencyContact,
      bool canDonatePlatelets});
}

/// @nodoc
class __$$MedicalProfileModelImplCopyWithImpl<$Res>
    extends _$MedicalProfileModelCopyWithImpl<$Res, _$MedicalProfileModelImpl>
    implements _$$MedicalProfileModelImplCopyWith<$Res> {
  __$$MedicalProfileModelImplCopyWithImpl(_$MedicalProfileModelImpl _value,
      $Res Function(_$MedicalProfileModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of MedicalProfileModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? bloodType = freezed,
    Object? isDonor = null,
    Object? emergencyContact = freezed,
    Object? canDonatePlatelets = null,
  }) {
    return _then(_$MedicalProfileModelImpl(
      bloodType: freezed == bloodType
          ? _value.bloodType
          : bloodType // ignore: cast_nullable_to_non_nullable
              as BloodType?,
      isDonor: null == isDonor
          ? _value.isDonor
          : isDonor // ignore: cast_nullable_to_non_nullable
              as bool,
      emergencyContact: freezed == emergencyContact
          ? _value.emergencyContact
          : emergencyContact // ignore: cast_nullable_to_non_nullable
              as String?,
      canDonatePlatelets: null == canDonatePlatelets
          ? _value.canDonatePlatelets
          : canDonatePlatelets // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MedicalProfileModelImpl implements _MedicalProfileModel {
  const _$MedicalProfileModelImpl(
      {this.bloodType,
      this.isDonor = false,
      this.emergencyContact,
      this.canDonatePlatelets = false});

  factory _$MedicalProfileModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$MedicalProfileModelImplFromJson(json);

  @override
  final BloodType? bloodType;
  @override
  @JsonKey()
  final bool isDonor;
  @override
  final String? emergencyContact;
  @override
  @JsonKey()
  final bool canDonatePlatelets;

  @override
  String toString() {
    return 'MedicalProfileModel(bloodType: $bloodType, isDonor: $isDonor, emergencyContact: $emergencyContact, canDonatePlatelets: $canDonatePlatelets)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MedicalProfileModelImpl &&
            (identical(other.bloodType, bloodType) ||
                other.bloodType == bloodType) &&
            (identical(other.isDonor, isDonor) || other.isDonor == isDonor) &&
            (identical(other.emergencyContact, emergencyContact) ||
                other.emergencyContact == emergencyContact) &&
            (identical(other.canDonatePlatelets, canDonatePlatelets) ||
                other.canDonatePlatelets == canDonatePlatelets));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, bloodType, isDonor, emergencyContact, canDonatePlatelets);

  /// Create a copy of MedicalProfileModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MedicalProfileModelImplCopyWith<_$MedicalProfileModelImpl> get copyWith =>
      __$$MedicalProfileModelImplCopyWithImpl<_$MedicalProfileModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MedicalProfileModelImplToJson(
      this,
    );
  }
}

abstract class _MedicalProfileModel implements MedicalProfileModel {
  const factory _MedicalProfileModel(
      {final BloodType? bloodType,
      final bool isDonor,
      final String? emergencyContact,
      final bool canDonatePlatelets}) = _$MedicalProfileModelImpl;

  factory _MedicalProfileModel.fromJson(Map<String, dynamic> json) =
      _$MedicalProfileModelImpl.fromJson;

  @override
  BloodType? get bloodType;
  @override
  bool get isDonor;
  @override
  String? get emergencyContact;
  @override
  bool get canDonatePlatelets;

  /// Create a copy of MedicalProfileModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MedicalProfileModelImplCopyWith<_$MedicalProfileModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
