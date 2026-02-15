import 'package:fpdart/fpdart.dart';
import 'package:mansour_family/core/error/failures.dart';
import 'package:mansour_family/features/transactions/domain/repositories/transaction_repository.dart';

/// Parameters for approving a transaction
class ApproveTransactionParams {
  final String transactionId;
  final String adminId;

  const ApproveTransactionParams({
    required this.transactionId,
    required this.adminId,
  });
}

/// Use case to approve a pending transaction
/// 
/// This use case handles the approval workflow:
/// - Validates that transaction ID and admin ID are provided
/// - Calls repository to approve the transaction
/// - Triggers atomic balance updates (Wallet + Fund) in the repository layer
/// 
/// The repository layer handles the Firestore transaction to ensure:
/// - Transaction status is updated to 'approved'
/// - Wallet balance is updated based on transaction type
/// - Fund total balance is updated atomically
class ApproveTransactionUseCase {
  final TransactionRepository _transactionRepository;

  ApproveTransactionUseCase(this._transactionRepository);

  /// Approve a transaction with validation
  /// 
  /// Parameters:
  /// - [params]: ApproveTransactionParams containing transaction ID and admin ID
  /// 
  /// Returns Either<Failure, void> on success
  Future<Either<Failure, void>> call(ApproveTransactionParams params) async {
    try {
      // Validate transaction ID
      if (params.transactionId.isEmpty) {
        return const Left(ValidationFailure('Transaction ID cannot be empty'));
      }

      // Validate admin ID
      if (params.adminId.isEmpty) {
        return const Left(ValidationFailure('Admin ID cannot be empty'));
      }

      // Approve transaction in repository
      final result = await _transactionRepository.approveTransaction(
        transactionId: params.transactionId,
        adminId: params.adminId,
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
