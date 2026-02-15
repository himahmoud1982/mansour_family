import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mansour_family/core/data/converters/timestamp_converter.dart';

part 'poll_model.freezed.dart';
part 'poll_model.g.dart';

/// Poll model for family voting and surveys
@freezed
class PollModel with _$PollModel {
  const factory PollModel({
    required String pollId,
    required String question,
    required List<String> options,
    @Default({}) Map<String, int> votes, // UID -> option index
    @Default(true) bool isActive,
    required String createdBy, // Admin UID
    @TimestampConverter() required DateTime createdAt,
    @TimestampConverter() DateTime? closedAt,
  }) = _PollModel;

  factory PollModel.fromJson(Map<String, dynamic> json) =>
      _$PollModelFromJson(json);
}
