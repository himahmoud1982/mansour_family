import 'package:fpdart/fpdart.dart';
import 'package:mansour_family/core/error/failures.dart';
import 'package:mansour_family/features/auth/domain/entities/user.dart';
import 'package:mansour_family/features/auth/domain/repositories/auth_repository.dart';

/// Use case to login a user with email/password
/// 
/// This use case handles the login flow:
/// 1. Authenticates with Firebase Auth using email/password
/// 2. Fetches the user document from Firestore
/// 3. Validates account status:
///    - If 'pending_approval': throws PendingApprovalFailure
///    - If 'banned': throws BannedFailure
///    - If 'active': returns the User entity
class LoginUseCase {
  final AuthRepository _authRepository;

  LoginUseCase(this._authRepository);

  /// Login with email and password
  /// 
  /// Parameters:
  /// - [email]: User's email address
  /// - [password]: User's password
  /// 
  /// Returns:
  /// - Right(User) with the logged-in user entity (only if account is active)
  /// - Left(PendingApprovalFailure) if account is pending approval
  /// - Left(BannedFailure) if account is banned
  /// - Left(AuthFailure) if authentication fails
  /// - Left(GeneralFailure) for other errors
  Future<Either<Failure, User>> call({
    required String email,
    required String password,
  }) async {
    // Validate email
    if (email.isEmpty) {
      return const Left(ValidationFailure('البريد الإلكتروني مطلوب'));
    }

    // Basic email validation - accepts TLDs with 2-63 characters (including .local)
    // Allows + in local part for email aliases
    final emailRegex = RegExp(r'^[\w\+\-\.]+@([\w-]+\.)+[\w-]{2,63}$');
    if (!emailRegex.hasMatch(email)) {
      return const Left(ValidationFailure('البريد الإلكتروني غير صالح'));
    }

    // Validate password
    if (password.isEmpty) {
      return const Left(ValidationFailure('كلمة المرور مطلوبة'));
    }

    // Delegate to repository which handles the full login flow
    return await _authRepository.login(
      email: email,
      password: password,
    );
  }
}
