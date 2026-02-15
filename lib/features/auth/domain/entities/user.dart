import 'package:equatable/equatable.dart';

/// Account status enumeration
enum AccountStatus {
  /// User account is active and fully functional
  active,
  
  /// User account is pending admin approval
  pendingApproval,
  
  /// User account has been banned/suspended
  banned,
}

/// User entity representing an authenticated user in the domain layer
class User extends Equatable {
  /// Unique user identifier (Firebase Auth UID)
  final String uid;
  
  /// User's email address
  final String email;
  
  /// User's phone number
  final String phoneNumber;
  
  /// User's display name
  final String? displayName;
  
  /// User's profile photo URL
  final String? photoUrl;
  
  /// Account status determines if user can access the app
  final AccountStatus accountStatus;
  
  /// Timestamp when user was created
  final DateTime createdAt;
  
  /// Timestamp when user was last updated
  final DateTime updatedAt;

  const User({
    required this.uid,
    required this.email,
    required this.phoneNumber,
    this.displayName,
    this.photoUrl,
    required this.accountStatus,
    required this.createdAt,
    required this.updatedAt,
  });

  /// Check if user is allowed to access the app
  bool get isAllowed => accountStatus == AccountStatus.active;

  /// Check if user account is pending approval
  bool get isPendingApproval => accountStatus == AccountStatus.pendingApproval;

  /// Check if user account is banned
  bool get isBanned => accountStatus == AccountStatus.banned;

  /// Create a copy of this User with some fields replaced
  User copyWith({
    String? uid,
    String? email,
    String? phoneNumber,
    Object? displayName = _sentinel,
    Object? photoUrl = _sentinel,
    AccountStatus? accountStatus,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return User(
      uid: uid ?? this.uid,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      displayName: displayName == _sentinel ? this.displayName : (displayName as String?),
      photoUrl: photoUrl == _sentinel ? this.photoUrl : (photoUrl as String?),
      accountStatus: accountStatus ?? this.accountStatus,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  static const _sentinel = Object();

  @override
  List<Object?> get props => [
        uid,
        email,
        phoneNumber,
        displayName,
        photoUrl,
        accountStatus,
        createdAt,
        updatedAt,
      ];
}
