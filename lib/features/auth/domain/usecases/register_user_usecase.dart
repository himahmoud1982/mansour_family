import 'package:fpdart/fpdart.dart';
import 'package:mansour_family/core/error/failures.dart';
import 'package:mansour_family/features/auth/domain/entities/user.dart';
import 'package:mansour_family/features/auth/domain/repositories/auth_repository.dart';

/// Use case to register a new user with email/password and whitelist check
/// 
/// This use case orchestrates the registration flow:
/// 1. Checks if the phone number is whitelisted
/// 2. Creates the user in Firebase Auth
/// 3. Creates a user document in Firestore with appropriate status
///    - 'active' if phone number is whitelisted
///    - 'pending_approval' if phone number is not whitelisted
class RegisterUserUseCase {
  final AuthRepository _authRepository;

  RegisterUserUseCase(this._authRepository);

  /// Register a new user
  /// 
  /// Parameters:
  /// - [email]: User's email address
  /// - [password]: User's password (min 6 characters)
  /// - [phoneNumber]: User's phone number (format: 079/077/078 + 7 digits = 10 digits total)
  /// - [displayName]: Optional display name
  /// 
  /// Returns:
  /// - Right(User) with the created user entity
  /// - Left(Failure) if registration fails
  Future<Either<Failure, User>> call({
    required String email,
    required String password,
    required String phoneNumber,
    String? displayName,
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

    if (password.length < 6) {
      return const Left(ValidationFailure('كلمة المرور يجب أن تكون 6 أحرف على الأقل'));
    }

    // Validate phone number
    if (phoneNumber.isEmpty) {
      return const Left(ValidationFailure('رقم الهاتف مطلوب'));
    }

    // Strict Regex: Must start with 07, followed by 8 digits. Total 10 digits.
    final jordanRegex = RegExp(r'^07[789]\d{7}$');
    if (!jordanRegex.hasMatch(phoneNumber)) {
      return const Left(ValidationFailure('رقم الهاتف يجب أن يتكون من 10 خانات ويبدأ بـ 07'));
    }

    // Delegate to repository which handles the full registration flow
    return await _authRepository.registerUser(
      email: email,
      password: password,
      phoneNumber: phoneNumber,
      displayName: displayName,
    );
  }
}
