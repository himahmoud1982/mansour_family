import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mansour_family/core/data/converters/timestamp_converter.dart';

part 'announcement_model.freezed.dart';
part 'announcement_model.g.dart';

/// Announcement type enum
enum AnnouncementType {
  @JsonValue('wedding')
  wedding,
  @JsonValue('death')
  death,
  @JsonValue('graduation')
  graduation,
  @JsonValue('birth')
  birth,
  @JsonValue('general')
  general,
}

/// Announcement model for "The Wall"
@freezed
class AnnouncementModel with _$AnnouncementModel {
  const factory AnnouncementModel({
    required String announcementId,
    required AnnouncementType type,
    required String title,
    required String body,
    @Default([]) List<String> mediaUrls,
    @Default(0) int interactionCount, // Likes/reactions
    required String createdBy, // User UID
    @TimestampConverter() required DateTime createdAt,
  }) = _AnnouncementModel;

  factory AnnouncementModel.fromJson(Map<String, dynamic> json) =>
      _$AnnouncementModelFromJson(json);
}
