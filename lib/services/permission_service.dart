import 'package:mansour_family/core/constants/app_constants.dart';
import 'package:mansour_family/features/user/data/models/access_control_model.dart';
import 'package:mansour_family/features/user/data/models/user_model.dart';

/// Permission Service for Role-Based Access Control (RBAC)
/// Handles permission checking and role validation
class PermissionService {
  /// Check if user has a specific permission
  bool hasPermission(UserModel user, String permission) {
    // Super admin has all permissions
    if (user.accessControl.role == UserRole.superAdmin) {
      return true;
    }

    // Check if user is suspended
    if (user.accessControl.isSuspended) {
      return false;
    }

    // Check if user is deleted
    if (user.accessControl.isDeleted) {
      return false;
    }

    // Check specific permission in permissions map
    return user.accessControl.permissions[permission] ?? false;
  }

  /// Check if user can manage funds
  bool canManageFunds(UserModel user) {
    return hasPermission(user, AppConstants.canManageFunds);
  }

  /// Check if user can approve payments
  bool canApprovePayments(UserModel user) {
    return hasPermission(user, AppConstants.canApprovePayments);
  }

  /// Check if user can post content
  bool canPostContent(UserModel user) {
    return hasPermission(user, AppConstants.canPostContent);
  }

  /// Check if user can manage other users
  bool canManageUsers(UserModel user) {
    return hasPermission(user, AppConstants.canManageUsers);
  }

  /// Check if user can send urgent notifications (blood bank)
  bool canSendUrgentNotifications(UserModel user) {
    return hasPermission(user, AppConstants.canSendUrgentNotifications);
  }

  /// Check if user is admin or super admin
  bool isAdmin(UserModel user) {
    return user.accessControl.role == UserRole.admin ||
        user.accessControl.role == UserRole.superAdmin;
  }

  /// Check if user is super admin
  bool isSuperAdmin(UserModel user) {
    return user.accessControl.role == UserRole.superAdmin;
  }

  /// Check if user is regular user
  bool isRegularUser(UserModel user) {
    return user.accessControl.role == UserRole.user;
  }

  /// Check if user account is active (not suspended or deleted)
  bool isAccountActive(UserModel user) {
    return !user.accessControl.isSuspended && !user.accessControl.isDeleted;
  }

  /// Get list of all permissions for a user
  List<String> getUserPermissions(UserModel user) {
    if (user.accessControl.role == UserRole.superAdmin) {
      return [
        AppConstants.canManageFunds,
        AppConstants.canApprovePayments,
        AppConstants.canPostContent,
        AppConstants.canManageUsers,
        AppConstants.canSendUrgentNotifications,
      ];
    }

    return user.accessControl.permissions.entries
        .where((entry) => entry.value == true)
        .map((entry) => entry.key)
        .toList();
  }

  /// Check if user can perform admin action on target user
  /// Super admin can act on anyone
  /// Admin cannot act on super admin
  bool canActOnUser(UserModel actor, UserModel target) {
    // Super admin can act on anyone
    if (actor.accessControl.role == UserRole.superAdmin) {
      return true;
    }

    // Admin cannot act on super admin
    if (actor.accessControl.role == UserRole.admin &&
        target.accessControl.role == UserRole.superAdmin) {
      return false;
    }

    // Admin can act on regular users
    if (actor.accessControl.role == UserRole.admin &&
        target.accessControl.role == UserRole.user) {
      return true;
    }

    // Regular users cannot act on others
    return false;
  }
}
