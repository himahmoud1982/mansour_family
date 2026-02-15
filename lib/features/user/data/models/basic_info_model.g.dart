// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'basic_info_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$BasicInfoModelImpl _$$BasicInfoModelImplFromJson(Map<String, dynamic> json) =>
    _$BasicInfoModelImpl(
      fullName: MultilingualNameModel.fromJson(
          json['fullName'] as Map<String, dynamic>),
      phone: json['phone'] as String,
      email: json['email'] as String?,
      address: json['address'] as String?,
      avatarUrl: json['avatarUrl'] as String?,
    );

Map<String, dynamic> _$$BasicInfoModelImplToJson(
        _$BasicInfoModelImpl instance) =>
    <String, dynamic>{
      'fullName': instance.fullName,
      'phone': instance.phone,
      'email': instance.email,
      'address': instance.address,
      'avatarUrl': instance.avatarUrl,
    };
