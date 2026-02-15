import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mansour_family/core/data/converters/timestamp_converter.dart';

part 'heritage_model.freezed.dart';
part 'heritage_model.g.dart';

/// Heritage model for family history and traditions
@freezed
class HeritageModel with _$HeritageModel {
  const factory HeritageModel({
    required String heritageId,
    required String title,
    required String content,
    @Default([]) List<String> mediaUrls,
    required String authorId, // User UID
    @TimestampConverter() required DateTime createdAt,
    @TimestampConverter() DateTime? updatedAt,
  }) = _HeritageModel;

  factory HeritageModel.fromJson(Map<String, dynamic> json) =>
      _$HeritageModelFromJson(json);
}
