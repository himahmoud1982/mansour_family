import 'package:fpdart/fpdart.dart';
import 'package:mansour_family/core/error/failures.dart';
import 'package:mansour_family/features/transactions/domain/repositories/transaction_repository.dart';

/// Parameters for rejecting a transaction
class RejectTransactionParams {
  final String transactionId;
  final String adminId;
  final String reason;

  const RejectTransactionParams({
    required this.transactionId,
    required this.adminId,
    required this.reason,
  });
}

/// Use case to reject a pending transaction
/// 
/// This use case handles the rejection workflow:
/// - Validates that transaction ID, admin ID, and rejection reason are provided
/// - Calls repository to reject the transaction
/// - Ensures NO balance changes occur (only status update)
/// 
/// The repository layer handles the status update to 'rejected'
/// without modifying any wallet or fund balances.
class RejectTransactionUseCase {
  final TransactionRepository _transactionRepository;

  RejectTransactionUseCase(this._transactionRepository);

  /// Reject a transaction with validation
  /// 
  /// Parameters:
  /// - [params]: RejectTransactionParams containing transaction ID, admin ID, and rejection reason
  /// 
  /// Returns Either<Failure, void> on success
  Future<Either<Failure, void>> call(RejectTransactionParams params) async {
    try {
      // Validate transaction ID
      if (params.transactionId.isEmpty) {
        return const Left(ValidationFailure('Transaction ID cannot be empty'));
      }

      // Validate admin ID
      if (params.adminId.isEmpty) {
        return const Left(ValidationFailure('Admin ID cannot be empty'));
      }

      // Validate rejection reason
      if (params.reason.trim().isEmpty) {
        return const Left(ValidationFailure('Rejection reason cannot be empty'));
      }

      // Reject transaction in repository
      final result = await _transactionRepository.rejectTransaction(
        transactionId: params.transactionId,
        adminId: params.adminId,
        reason: params.reason,
      );

      return result.fold(
        (failure) => Left(failure),
        (_) => const Right(null),
      );
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }
}
