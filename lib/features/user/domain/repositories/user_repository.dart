import 'package:fpdart/fpdart.dart';
import 'package:mansour_family/core/error/failures.dart';
import 'package:mansour_family/features/user/data/models/user_model.dart';

/// User Repository Interface
/// Defines contract for user data operations
abstract class UserRepository {
  /// Get user by UID
  Future<Either<Failure, UserModel>> getUserById(String uid);
  
  /// Create new user
  Future<Either<Failure, void>> createUser(UserModel user);
  
  /// Update user data
  Future<Either<Failure, void>> updateUser(UserModel user);
  
  /// Delete user (soft delete)
  Future<Either<Failure, void>> deleteUser(String uid);
  
  /// Get all users (for admin)
  Future<Either<Failure, List<UserModel>>> getAllUsers();
  
  /// Get users by role
  Future<Either<Failure, List<UserModel>>> getUsersByRole(String role);
  
  /// Search users by name
  Future<Either<Failure, List<UserModel>>> searchUsersByName(String query);
  
  /// Get public professional profiles (for directory)
  Future<Either<Failure, List<UserModel>>> getPublicProfessionals();
  
  /// Get blood donors by blood type
  Future<Either<Failure, List<UserModel>>> getDonorsByBloodType(String bloodType);
  
  /// Update user's medical profile
  Future<Either<Failure, void>> updateMedicalProfile({
    required String uid,
    required Map<String, dynamic> medicalData,
  });
  
  /// Listen to user changes (real-time)
  Stream<Either<Failure, UserModel>> watchUser(String uid);
}
