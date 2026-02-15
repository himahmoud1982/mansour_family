import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:mansour_family/core/data/converters/timestamp_converter.dart';

part 'system_meta_model.freezed.dart';
part 'system_meta_model.g.dart';

/// System metadata model
@freezed
class SystemMetaModel with _$SystemMetaModel {
  const factory SystemMetaModel({
    required String qrCode, // Fixed QR code ID for user
    @Default([]) List<String> badges, // Achievement badges
    @TimestampConverter() DateTime? termsAcceptedAt,
    @TimestampConverter() DateTime? createdAt,
    @TimestampConverter() DateTime? updatedAt,
  }) = _SystemMetaModel;

  factory SystemMetaModel.fromJson(Map<String, dynamic> json) =>
      _$SystemMetaModelFromJson(json);
}
