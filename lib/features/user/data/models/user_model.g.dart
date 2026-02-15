// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserModelImpl _$$UserModelImplFromJson(Map<String, dynamic> json) =>
    _$UserModelImpl(
      uid: json['uid'] as String,
      basicInfo:
          BasicInfoModel.fromJson(json['basicInfo'] as Map<String, dynamic>),
      familyProfile: FamilyProfileModel.fromJson(
          json['familyProfile'] as Map<String, dynamic>),
      professionalProfile: ProfessionalProfileModel.fromJson(
          json['professionalProfile'] as Map<String, dynamic>),
      medicalProfile: MedicalProfileModel.fromJson(
          json['medicalProfile'] as Map<String, dynamic>),
      accessControl: AccessControlModel.fromJson(
          json['accessControl'] as Map<String, dynamic>),
      systemMeta:
          SystemMetaModel.fromJson(json['systemMeta'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$UserModelImplToJson(_$UserModelImpl instance) =>
    <String, dynamic>{
      'uid': instance.uid,
      'basicInfo': instance.basicInfo,
      'familyProfile': instance.familyProfile,
      'professionalProfile': instance.professionalProfile,
      'medicalProfile': instance.medicalProfile,
      'accessControl': instance.accessControl,
      'systemMeta': instance.systemMeta,
    };
