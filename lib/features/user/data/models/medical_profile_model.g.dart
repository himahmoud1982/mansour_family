// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'medical_profile_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MedicalProfileModelImpl _$$MedicalProfileModelImplFromJson(
        Map<String, dynamic> json) =>
    _$MedicalProfileModelImpl(
      bloodType: $enumDecodeNullable(_$BloodTypeEnumMap, json['bloodType']),
      isDonor: json['isDonor'] as bool? ?? false,
      emergencyContact: json['emergencyContact'] as String?,
      canDonatePlatelets: json['canDonatePlatelets'] as bool? ?? false,
    );

Map<String, dynamic> _$$MedicalProfileModelImplToJson(
        _$MedicalProfileModelImpl instance) =>
    <String, dynamic>{
      'bloodType': _$BloodTypeEnumMap[instance.bloodType],
      'isDonor': instance.isDonor,
      'emergencyContact': instance.emergencyContact,
      'canDonatePlatelets': instance.canDonatePlatelets,
    };

const _$BloodTypeEnumMap = {
  BloodType.aPositive: 'A+',
  BloodType.aNegative: 'A-',
  BloodType.bPositive: 'B+',
  BloodType.bNegative: 'B-',
  BloodType.abPositive: 'AB+',
  BloodType.abNegative: 'AB-',
  BloodType.oPositive: 'O+',
  BloodType.oNegative: 'O-',
};
