// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'system_meta_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SystemMetaModelImpl _$$SystemMetaModelImplFromJson(
        Map<String, dynamic> json) =>
    _$SystemMetaModelImpl(
      qrCode: json['qrCode'] as String,
      badges: (json['badges'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      termsAcceptedAt:
          const TimestampConverter().fromJson(json['termsAcceptedAt']),
      createdAt: const TimestampConverter().fromJson(json['createdAt']),
      updatedAt: const TimestampConverter().fromJson(json['updatedAt']),
    );

Map<String, dynamic> _$$SystemMetaModelImplToJson(
        _$SystemMetaModelImpl instance) =>
    <String, dynamic>{
      'qrCode': instance.qrCode,
      'badges': instance.badges,
      'termsAcceptedAt':
          const TimestampConverter().toJson(instance.termsAcceptedAt),
      'createdAt': const TimestampConverter().toJson(instance.createdAt),
      'updatedAt': const TimestampConverter().toJson(instance.updatedAt),
    };
