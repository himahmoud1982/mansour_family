import 'package:fpdart/fpdart.dart';
import 'package:mansour_family/core/error/failures.dart';
import 'package:mansour_family/features/funds/data/models/fund_model.dart';
import 'package:mansour_family/features/funds/domain/repositories/fund_repository.dart';
import 'package:mansour_family/features/transactions/data/models/transaction_model.dart';
import 'package:mansour_family/features/transactions/domain/repositories/transaction_repository.dart';

/// Result of loan eligibility check
class LoanEligibilityResult {
  final bool isEligible;
  final String? reason;
  final int consecutiveMonthsContributed;
  final int requiredMonths;

  const LoanEligibilityResult({
    required this.isEligible,
    this.reason,
    required this.consecutiveMonthsContributed,
    required this.requiredMonths,
  });
}

/// Use case to check if a member is eligible for a loan based on the dynamic eligibility rule
/// 
/// Rule: A member is only eligible for a loan if they have been a contributing
/// member for at least the configured number of consecutive months (default: 3).
/// The required months is dynamically fetched from the Fund configuration.
class CheckLoanEligibilityUseCase {
  final TransactionRepository _transactionRepository;
  final FundRepository _fundRepository;

  CheckLoanEligibilityUseCase(
    this._transactionRepository,
    this._fundRepository,
  );

  /// Check loan eligibility for a specific user
  /// 
  /// Parameters:
  /// - [uid]: User ID to check eligibility for
  /// - [fundId]: Fund ID to check eligibility for (required)
  /// 
  /// Returns [LoanEligibilityResult] with eligibility status and reason
  Future<Either<Failure, LoanEligibilityResult>> call({
    required String uid,
    required String fundId,
  }) async {
    try {
      // Step 1: Fetch the Fund entity to get the configured loanEligibilityMonths
      final fundResult = await _fundRepository.getFundById(fundId);

      final fund = await fundResult.fold(
        (failure) => failure,
        (fund) => fund,
      );

      if (fund is Failure) {
        return Left(fund);
      }

      if (fund is FundModel) {
        // Get the configured loan eligibility months from FundConfig
        // If null, loans are not available for this fund
        final requiredMonths = fund.config.loanEligibilityMonths;
        
        // Check if loans are available for this fund
        if (requiredMonths == null || !fund.config.canLend) {
          return const Right(LoanEligibilityResult(
            isEligible: false,
            reason: 'هذا الصندوق لا يدعم القروض.',
            consecutiveMonthsContributed: 0,
            requiredMonths: 0,
          ));
        }

        // Step 2: Retrieve user's transaction history (monthlyFee transactions)
        final paymentsResult = await _transactionRepository.getLastPayments(
          uid: uid,
          limit: requiredMonths * 2, // Get more than needed to check consecutiveness
          fundId: fundId,
          transactionType: TransactionType.monthlyFeeDeduction,
        );

        return paymentsResult.fold(
          (failure) => Left(failure),
          (paymentTransactions) {
            // Step 3: Verify the user has paid monthlyFee for the configured number of months consecutively
            final consecutiveMonths = _calculateConsecutiveMonths(
              paymentTransactions,
              requiredMonths,
            );

            // Check eligibility
            if (consecutiveMonths >= requiredMonths) {
              return Right(LoanEligibilityResult(
                isEligible: true,
                consecutiveMonthsContributed: consecutiveMonths,
                requiredMonths: requiredMonths,
              ));
            } else {
              return Right(LoanEligibilityResult(
                isEligible: false,
                reason: 'يجب على العضو المساهمة لمدة $requiredMonths أشهر متتالية على الأقل. '
                    'الحالي: $consecutiveMonths شهر(أشهر)',
                consecutiveMonthsContributed: consecutiveMonths,
                requiredMonths: requiredMonths,
              ));
            }
          },
        );
      }

      return const Left(GeneralFailure('خطأ غير متوقع أثناء جلب بيانات الصندوق'));
    } catch (e) {
      return Left(GeneralFailure('حدث خطأ غير متوقع: ${e.toString()}'));
    }
  }

  /// Calculate the number of consecutive months a user has paid monthly fees
  /// 
  /// This method checks if there are monthly fee payments in consecutive months
  /// starting from the most recent transaction month going backwards.
  /// 
  /// Parameters:
  /// - [transactions]: List of monthly fee transactions
  /// - [maxMonths]: Maximum number of months to check (typically the required months)
  int _calculateConsecutiveMonths(
    List<TransactionModel> transactions,
    int maxMonths,
  ) {
    if (transactions.isEmpty) return 0;

    // Find the most recent transaction date
    final sortedTransactions = List<TransactionModel>.from(transactions)
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    
    final mostRecentDate = sortedTransactions.first.createdAt;
    int consecutiveMonths = 0;

    // Start checking from the most recent transaction month
    for (int i = 0; i < maxMonths; i++) {
      // Calculate the month to check (going backwards from most recent month)
      final checkDate = DateTime(mostRecentDate.year, mostRecentDate.month - i, 1);
      
      // Check if there's a monthly fee payment in this month
      final hasPaymentInMonth = transactions.any((t) {
        final transactionDate = t.createdAt;
        return transactionDate.year == checkDate.year &&
               transactionDate.month == checkDate.month;
      });

      if (hasPaymentInMonth) {
        consecutiveMonths++;
      } else {
        // Break on first month without a payment
        break;
      }
    }

    return consecutiveMonths;
  }
}
