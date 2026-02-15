import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mansour_family/core/data/converters/timestamp_converter.dart';

part 'event_model.freezed.dart';
part 'event_model.g.dart';

/// Event model for family gatherings and activities
@freezed
class EventModel with _$EventModel {
  const factory EventModel({
    required String eventId,
    required String title,
    @TimestampConverter() required DateTime date,
    required String location,
    @Default([]) List<String> attendees, // UIDs of users who attended (QR scanned)
    String? description,
    String? imageUrl,
    required String createdBy, // Admin UID
    @TimestampConverter() required DateTime createdAt,
  }) = _EventModel;

  factory EventModel.fromJson(Map<String, dynamic> json) =>
      _$EventModelFromJson(json);
}
