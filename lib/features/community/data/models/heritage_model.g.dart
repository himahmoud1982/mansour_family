// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'heritage_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$HeritageModelImpl _$$HeritageModelImplFromJson(Map<String, dynamic> json) =>
    _$HeritageModelImpl(
      heritageId: json['heritageId'] as String,
      title: json['title'] as String,
      content: json['content'] as String,
      mediaUrls: (json['mediaUrls'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      authorId: json['authorId'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: const TimestampConverter().fromJson(json['updatedAt']),
    );

Map<String, dynamic> _$$HeritageModelImplToJson(_$HeritageModelImpl instance) =>
    <String, dynamic>{
      'heritageId': instance.heritageId,
      'title': instance.title,
      'content': instance.content,
      'mediaUrls': instance.mediaUrls,
      'authorId': instance.authorId,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': const TimestampConverter().toJson(instance.updatedAt),
    };
