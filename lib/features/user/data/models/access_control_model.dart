import 'package:freezed_annotation/freezed_annotation.dart';

part 'access_control_model.freezed.dart';
part 'access_control_model.g.dart';

/// User role enum
enum UserRole {
  @JsonValue('super_admin')
  superAdmin,
  @JsonValue('admin')
  admin,
  @JsonValue('user')
  user,
}

/// Access control model for RBAC (Role-Based Access Control)
@freezed
class AccessControlModel with _$AccessControlModel {
  const factory AccessControlModel({
    required UserRole role,
    @Default({}) Map<String, bool> permissions,
    @Default(false) bool isSuspended,
    @Default(false) bool isDeleted,
  }) = _AccessControlModel;

  factory AccessControlModel.fromJson(Map<String, dynamic> json) =>
      _$AccessControlModelFromJson(json);
}
