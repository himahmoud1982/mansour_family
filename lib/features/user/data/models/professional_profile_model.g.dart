// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'professional_profile_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ProfessionalProfileModelImpl _$$ProfessionalProfileModelImplFromJson(
        Map<String, dynamic> json) =>
    _$ProfessionalProfileModelImpl(
      jobTitle: json['jobTitle'] as String?,
      company: json['company'] as String?,
      phoneWork: json['phoneWork'] as String?,
      isPublic: json['isPublic'] as bool? ?? false,
    );

Map<String, dynamic> _$$ProfessionalProfileModelImplToJson(
        _$ProfessionalProfileModelImpl instance) =>
    <String, dynamic>{
      'jobTitle': instance.jobTitle,
      'company': instance.company,
      'phoneWork': instance.phoneWork,
      'isPublic': instance.isPublic,
    };
