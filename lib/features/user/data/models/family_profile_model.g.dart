// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'family_profile_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$FamilyProfileModelImpl _$$FamilyProfileModelImplFromJson(
        Map<String, dynamic> json) =>
    _$FamilyProfileModelImpl(
      parentId: json['parentId'] as String?,
      maritalStatus: $enumDecode(_$MaritalStatusEnumMap, json['maritalStatus']),
      wifeName: json['wifeName'] as String?,
      dependents: (json['dependents'] as List<dynamic>?)
              ?.map((e) => DependentModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$FamilyProfileModelImplToJson(
        _$FamilyProfileModelImpl instance) =>
    <String, dynamic>{
      'parentId': instance.parentId,
      'maritalStatus': _$MaritalStatusEnumMap[instance.maritalStatus]!,
      'wifeName': instance.wifeName,
      'dependents': instance.dependents,
    };

const _$MaritalStatusEnumMap = {
  MaritalStatus.single: 'single',
  MaritalStatus.married: 'married',
  MaritalStatus.divorced: 'divorced',
  MaritalStatus.widowed: 'widowed',
};
