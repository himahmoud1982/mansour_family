// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dependent_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DependentModelImpl _$$DependentModelImplFromJson(Map<String, dynamic> json) =>
    _$DependentModelImpl(
      name: json['name'] as String,
      dob: DateTime.parse(json['dob'] as String),
      gender: json['gender'] as String,
      relation: json['relation'] as String,
    );

Map<String, dynamic> _$$DependentModelImplToJson(
        _$DependentModelImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'dob': instance.dob.toIso8601String(),
      'gender': instance.gender,
      'relation': instance.relation,
    };
