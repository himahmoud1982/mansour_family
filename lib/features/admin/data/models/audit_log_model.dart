import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mansour_family/core/data/converters/timestamp_converter.dart';

part 'audit_log_model.freezed.dart';
part 'audit_log_model.g.dart';

/// Audit log model for tracking admin actions
@freezed
class AuditLogModel with _$AuditLogModel {
  const factory AuditLogModel({
    required String logId,
    required String action, // e.g., "approved_payment", "suspended_user"
    required String adminId, // UID of admin who performed action
    String? targetId, // UID of affected user/resource
    String? oldValue,
    String? newValue,
    @TimestampConverter() required DateTime timestamp,
  }) = _AuditLogModel;

  factory AuditLogModel.fromJson(Map<String, dynamic> json) =>
      _$AuditLogModelFromJson(json);
}
