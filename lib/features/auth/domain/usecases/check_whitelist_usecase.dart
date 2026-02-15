import 'package:fpdart/fpdart.dart';
import 'package:mansour_family/core/error/failures.dart';
import 'package:mansour_family/features/auth/domain/repositories/auth_repository.dart';

/// Use case to check if a phone number is whitelisted
/// 
/// This use case queries the `allowed_numbers` collection in Firestore
/// to determine if a phone number is allowed to register with active status.
class CheckWhitelistUseCase {
  final AuthRepository _authRepository;

  CheckWhitelistUseCase(this._authRepository);

  /// Check if a phone number is whitelisted
  /// 
  /// Parameters:
  /// - [phoneNumber]: The phone number to check (format: 079/077/078 + 7 digits = 10 digits total)
  /// 
  /// Returns:
  /// - Right(true) if the phone number is in the whitelist
  /// - Right(false) if the phone number is not in the whitelist
  /// - Left(Failure) if there's an error checking the whitelist
  Future<Either<Failure, bool>> call(String phoneNumber) async {
    // Validate phone number format
    if (phoneNumber.isEmpty) {
      return const Left(ValidationFailure('رقم الهاتف مطلوب'));
    }

    // Strict Regex: Must start with 07, followed by 8 digits. Total 10 digits.
    final jordanRegex = RegExp(r'^07[789]\d{7}$');
    if (!jordanRegex.hasMatch(phoneNumber)) {
      return const Left(ValidationFailure('رقم الهاتف يجب أن يتكون من 10 خانات ويبدأ بـ 07'));
    }

    // Delegate to repository
    return await _authRepository.checkWhitelist(phoneNumber);
  }
}
