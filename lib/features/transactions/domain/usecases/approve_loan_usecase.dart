import 'package:fpdart/fpdart.dart';
import 'package:mansour_family/core/error/failures.dart';
import 'package:mansour_family/features/funds/data/models/wallet_model.dart';
import 'package:mansour_family/features/funds/domain/repositories/fund_repository.dart';
import 'package:mansour_family/features/transactions/data/models/transaction_model.dart';
import 'package:mansour_family/features/transactions/domain/repositories/transaction_repository.dart';

/// Parameters for approving a loan
class ApproveLoanParams {
  final String transactionId;
  final String adminId;

  const ApproveLoanParams({
    required this.transactionId,
    required this.adminId,
  });
}

/// Use case to approve a loan request
/// 
/// This use case handles the loan approval workflow:
/// - Validates the loan request transaction exists and is pending
/// - Creates a loan schedule based on fund configuration
/// - Atomically updates wallet balance, loan debt, and loan schedule
/// - Updates transaction status to approved
/// 
/// The loan schedule is created based on the fund's loan term configuration.
/// Default loan term is 12 months if not specified in fund config.
class ApproveLoanUseCase {
  final TransactionRepository _transactionRepository;
  final FundRepository _fundRepository;

  ApproveLoanUseCase(
    this._transactionRepository,
    this._fundRepository,
  );

  /// Approve a loan request with schedule creation
  /// 
  /// Parameters:
  /// - [params]: ApproveLoanParams containing transactionId and adminId
  /// 
  /// Returns Either<Failure, void> on success
  Future<Either<Failure, void>> call(ApproveLoanParams params) async {
    try {
      // Validate transaction ID
      if (params.transactionId.isEmpty) {
        return const Left(ValidationFailure('معرف المعاملة لا يمكن أن يكون فارغاً'));
      }

      // Validate admin ID
      if (params.adminId.isEmpty) {
        return const Left(ValidationFailure('معرف المسؤول لا يمكن أن يكون فارغاً'));
      }

      // Step 1: Get the loan request transaction
      final transactionResult = await _transactionRepository.getTransactionById(
        params.transactionId,
      );

      final transaction = await transactionResult.fold(
        (failure) => failure,
        (transaction) => transaction,
      );

      if (transaction is Failure) {
        return Left(transaction);
      }

      // Step 2: Validate transaction type and status
      if (transaction.type != TransactionType.loanRequest) {
        return const Left(ValidationFailure('هذه المعاملة ليست طلب قرض'));
      }

      if (transaction.status != TransactionStatus.pending) {
        return const Left(ValidationFailure('طلب القرض ليس في حالة انتظار'));
      }

      // Step 3: Get fund details to determine loan term
      final fundId = transaction.fundId;
      if (fundId == null || fundId.isEmpty) {
        return const Left(ValidationFailure('طلب القرض غير مرتبط بصندوق'));
      }

      final fundResult = await _fundRepository.getFundById(fundId);

      final fund = await fundResult.fold(
        (failure) => failure,
        (fund) => fund,
      );

      if (fund is Failure) {
        return Left(fund);
      }

      // Step 4: Determine loan term (default 12 months)
      final loanTermMonths = _determineLoanTerm(fund);

      // Step 5: Create loan schedule
      final loanSchedule = _createLoanSchedule(
        amount: transaction.amount,
        termMonths: loanTermMonths,
        startDate: DateTime.now(),
      );

      // Step 6: Approve the transaction with schedule
      final approveResult = await _transactionRepository.approveLoanWithSchedule(
        transactionId: params.transactionId,
        adminId: params.adminId,
        loanSchedule: loanSchedule,
      );

      return approveResult;
    } catch (e) {
      return Left(GeneralFailure('حدث خطأ غير متوقع: ${e.toString()}'));
    }
  }

  /// Determine loan term based on fund configuration
  /// 
  /// Returns the number of months for loan repayment.
  /// Default is 12 months if not specified in fund config.
  int _determineLoanTerm(dynamic fund) {
    // Check if fund has a specific loan term configuration
    // For now, we'll use a default of 12 months
    // This can be extended to read from fund.config.loanTermMonths if added
    return 12;
  }

  /// Create loan schedule with monthly installments
  /// 
  /// Parameters:
  /// - [amount]: Total loan amount
  /// - [termMonths]: Number of months for repayment
  /// - [startDate]: Start date for the loan (usually approval date)
  /// 
  /// Returns list of LoanScheduleItemModel with due dates and amounts
  List<LoanScheduleItemModel> _createLoanSchedule({
    required double amount,
    required int termMonths,
    required DateTime startDate,
  }) {
    final schedule = <LoanScheduleItemModel>[];
    final monthlyAmount = amount / termMonths;

    for (int i = 1; i <= termMonths; i++) {
      // Calculate due date (same day of month, i months from start)
      final dueDate = DateTime(
        startDate.year + (startDate.month + i - 1) ~/ 12,
        (startDate.month + i - 1) % 12 + 1,
        startDate.day,
      );

      schedule.add(LoanScheduleItemModel(
        dueDate: dueDate,
        amount: monthlyAmount,
        isPaid: false,
      ));
    }

    return schedule;
  }
}
