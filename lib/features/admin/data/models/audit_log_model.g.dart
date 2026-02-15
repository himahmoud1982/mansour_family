// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'audit_log_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AuditLogModelImpl _$$AuditLogModelImplFromJson(Map<String, dynamic> json) =>
    _$AuditLogModelImpl(
      logId: json['logId'] as String,
      action: json['action'] as String,
      adminId: json['adminId'] as String,
      targetId: json['targetId'] as String?,
      oldValue: json['oldValue'] as String?,
      newValue: json['newValue'] as String?,
      timestamp: DateTime.parse(json['timestamp'] as String),
    );

Map<String, dynamic> _$$AuditLogModelImplToJson(_$AuditLogModelImpl instance) =>
    <String, dynamic>{
      'logId': instance.logId,
      'action': instance.action,
      'adminId': instance.adminId,
      'targetId': instance.targetId,
      'oldValue': instance.oldValue,
      'newValue': instance.newValue,
      'timestamp': instance.timestamp.toIso8601String(),
    };
