// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'access_control_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AccessControlModelImpl _$$AccessControlModelImplFromJson(
        Map<String, dynamic> json) =>
    _$AccessControlModelImpl(
      role: $enumDecode(_$UserRoleEnumMap, json['role']),
      permissions: (json['permissions'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, e as bool),
          ) ??
          const {},
      isSuspended: json['isSuspended'] as bool? ?? false,
      isDeleted: json['isDeleted'] as bool? ?? false,
    );

Map<String, dynamic> _$$AccessControlModelImplToJson(
        _$AccessControlModelImpl instance) =>
    <String, dynamic>{
      'role': _$UserRoleEnumMap[instance.role]!,
      'permissions': instance.permissions,
      'isSuspended': instance.isSuspended,
      'isDeleted': instance.isDeleted,
    };

const _$UserRoleEnumMap = {
  UserRole.superAdmin: 'super_admin',
  UserRole.admin: 'admin',
  UserRole.user: 'user',
};
