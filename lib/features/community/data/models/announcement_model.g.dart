// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'announcement_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AnnouncementModelImpl _$$AnnouncementModelImplFromJson(
        Map<String, dynamic> json) =>
    _$AnnouncementModelImpl(
      announcementId: json['announcementId'] as String,
      type: $enumDecode(_$AnnouncementTypeEnumMap, json['type']),
      title: json['title'] as String,
      body: json['body'] as String,
      mediaUrls: (json['mediaUrls'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      interactionCount: (json['interactionCount'] as num?)?.toInt() ?? 0,
      createdBy: json['createdBy'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$$AnnouncementModelImplToJson(
        _$AnnouncementModelImpl instance) =>
    <String, dynamic>{
      'announcementId': instance.announcementId,
      'type': _$AnnouncementTypeEnumMap[instance.type]!,
      'title': instance.title,
      'body': instance.body,
      'mediaUrls': instance.mediaUrls,
      'interactionCount': instance.interactionCount,
      'createdBy': instance.createdBy,
      'createdAt': instance.createdAt.toIso8601String(),
    };

const _$AnnouncementTypeEnumMap = {
  AnnouncementType.wedding: 'wedding',
  AnnouncementType.death: 'death',
  AnnouncementType.graduation: 'graduation',
  AnnouncementType.birth: 'birth',
  AnnouncementType.general: 'general',
};
