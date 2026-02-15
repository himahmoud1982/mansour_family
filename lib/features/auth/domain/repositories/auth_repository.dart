import 'package:fpdart/fpdart.dart';
import 'package:mansour_family/core/error/failures.dart';
import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;
import 'package:mansour_family/features/auth/domain/entities/user.dart';

/// Authentication Repository Interface
/// Defines contract for authentication operations
abstract class AuthRepository {
  /// Get current authenticated user
  Either<Failure, firebase_auth.User?> getCurrentUser();
  
  /// Sign in with phone number
  /// Returns verification ID for OTP verification
  Future<Either<Failure, String>> signInWithPhone(String phoneNumber);
  
  /// Verify OTP code
  /// Returns authenticated user on success
  Future<Either<Failure, firebase_auth.User>> verifyOTP({
    required String verificationId,
    required String otpCode,
  });
  
  /// Sign out current user
  Future<Either<Failure, void>> signOut();
  
  /// Check if user is authenticated
  bool isAuthenticated();
  
  /// Listen to authentication state changes
  Stream<firebase_auth.User?> authStateChanges();

  // ==================== NEW AUTHENTICATION FLOW METHODS ====================
  
  /// Check if a phone number is whitelisted in the allowed_numbers collection
  /// Returns true if the number is allowed, false otherwise
  Future<Either<Failure, bool>> checkWhitelist(String phoneNumber);
  
  /// Check if a user exists in Firestore by phone number
  /// Used for Smart Auth flow to determine if user should login or register
  /// Returns true if user exists, false otherwise
  Future<Either<Failure, bool>> checkUserExists(String phone);
  
  /// Register a new user with email/password and create Firestore document
  /// 
  /// Parameters:
  /// - [email]: User's email address
  /// - [password]: User's password
  /// - [phoneNumber]: User's phone number (used for whitelist check)
  /// - [displayName]: Optional display name
  /// 
  /// Returns the created User entity with appropriate account status:
  /// - 'active' if phone number is whitelisted
  /// - 'pending_approval' if phone number is not whitelisted
  Future<Either<Failure, User>> registerUser({
    required String email,
    required String password,
    required String phoneNumber,
    String? displayName,
  });
  
  /// Login with email/password
  /// 
  /// Returns the User entity on success.
  /// Throws specific failures based on account status:
  /// - [PendingApprovalFailure] if account status is 'pending_approval'
  /// - [BannedFailure] if account status is 'banned'
  Future<Either<Failure, User>> login({
    required String email,
    required String password,
  });
  
  /// Get user document from Firestore by UID
  Future<Either<Failure, User>> getUserById(String uid);
  
  /// Update user account status (admin function)
  Future<Either<Failure, void>> updateAccountStatus({
    required String uid,
    required AccountStatus status,
  });

  // ==================== WHITELIST MANAGEMENT METHODS ====================

  /// Add a phone number to the whitelist (Super Admin only)
  /// 
  /// Parameters:
  /// - [phoneNumber]: The phone number to add (local Jordanian format: 079/077/078)
  /// - [name]: Optional name for the whitelisted user
  /// - [isSuperAdmin]: Whether this user should have super admin privileges
  Future<Either<Failure, void>> addToWhitelist({
    required String phoneNumber,
    String? name,
    bool isSuperAdmin = false,
  });

  /// Remove a phone number from the whitelist (Super Admin only)
  Future<Either<Failure, void>> removeFromWhitelist(String phoneNumber);

  /// Get all whitelisted phone numbers (Super Admin only)
  Future<Either<Failure, List<Map<String, dynamic>>>> getWhitelist();

  /// Seed the first Super Admin (development/bootstrap only)
  /// Creates a super admin entry in the whitelist if it doesn't exist
  Future<Either<Failure, void>> seedSuperAdmin({
    required String phoneNumber,
    String name = 'System Admin',
  });

  // ==================== ADMIN PASSWORD RESET METHODS ====================

  /// Reset user password (Admin only)
  /// 
  /// Parameters:
  /// - [uid]: The user ID whose password will be reset
  /// - [newPassword]: The new temporary password
  /// 
  /// Returns void on success, Failure on error
  Future<Either<Failure, void>> adminResetPassword({
    required String uid,
    required String newPassword,
  });
}
