import 'package:mansour_family/features/auth/domain/entities/user.dart';

/// User model for data layer
/// Handles serialization/deserialization from Firestore
class UserModel {
  final String uid;
  final String email;
  final String phoneNumber;
  final String? displayName;
  final String? photoUrl;
  final String accountStatus;
  final DateTime createdAt;
  final DateTime updatedAt;

  const UserModel({
    required this.uid,
    required this.email,
    required this.phoneNumber,
    this.displayName,
    this.photoUrl,
    required this.accountStatus,
    required this.createdAt,
    required this.updatedAt,
  });

  /// Create UserModel from Firestore document
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      uid: json['uid'] as String,
      email: json['email'] as String,
      phoneNumber: json['phoneNumber'] as String,
      displayName: json['displayName'] as String?,
      photoUrl: json['photoUrl'] as String?,
      accountStatus: json['accountStatus'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );
  }

  /// Convert UserModel to Firestore document
  Map<String, dynamic> toJson() {
    return {
      'uid': uid,
      'email': email,
      'phoneNumber': phoneNumber,
      'displayName': displayName,
      'photoUrl': photoUrl,
      'accountStatus': accountStatus,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  /// Convert UserModel to User entity
  User toEntity() {
    return User(
      uid: uid,
      email: email,
      phoneNumber: phoneNumber,
      displayName: displayName,
      photoUrl: photoUrl,
      accountStatus: _parseAccountStatus(accountStatus),
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }

  /// Create UserModel from User entity
  factory UserModel.fromEntity(User user) {
    return UserModel(
      uid: user.uid,
      email: user.email,
      phoneNumber: user.phoneNumber,
      displayName: user.displayName,
      photoUrl: user.photoUrl,
      accountStatus: _accountStatusToString(user.accountStatus),
      createdAt: user.createdAt,
      updatedAt: user.updatedAt,
    );
  }

  /// Parse account status string to enum
  AccountStatus _parseAccountStatus(String status) {
    switch (status) {
      case 'active':
        return AccountStatus.active;
      case 'pending_approval':
        return AccountStatus.pendingApproval;
      case 'banned':
        return AccountStatus.banned;
      default:
        return AccountStatus.pendingApproval;
    }
  }

  /// Convert account status enum to string
  static String _accountStatusToString(AccountStatus status) {
    switch (status) {
      case AccountStatus.active:
        return 'active';
      case AccountStatus.pendingApproval:
        return 'pending_approval';
      case AccountStatus.banned:
        return 'banned';
    }
  }
}
