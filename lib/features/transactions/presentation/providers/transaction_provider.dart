import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:mansour_family/core/error/failures.dart';
import 'package:mansour_family/features/transactions/data/models/transaction_model.dart';
import 'package:mansour_family/features/transactions/data/repositories/transaction_repository_impl.dart';
import 'package:mansour_family/features/transactions/domain/repositories/transaction_repository.dart';
import 'package:mansour_family/features/transactions/domain/usecases/process_transaction_usecase.dart';
import 'package:mansour_family/features/transactions/domain/usecases/approve_transaction_usecase.dart';
import 'package:mansour_family/features/transactions/domain/usecases/approve_loan_usecase.dart';
import 'package:mansour_family/features/transactions/domain/usecases/reject_transaction_usecase.dart';
import 'package:mansour_family/features/transactions/domain/usecases/request_loan_usecase.dart';
import 'package:mansour_family/features/transactions/domain/usecases/repay_loan_usecase.dart';
import 'package:mansour_family/features/transactions/domain/usecases/check_loan_eligibility_usecase.dart';
import 'package:mansour_family/features/funds/presentation/providers/fund_provider.dart';
import 'package:mansour_family/features/user/presentation/providers/user_provider.dart';

part 'transaction_provider.g.dart';

/// Provider for TransactionRepository instance
@riverpod
TransactionRepository transactionRepository(TransactionRepositoryRef ref) {
  return TransactionRepositoryImpl(
    fundRepository: ref.watch(fundRepositoryProvider),
    userRepository: ref.watch(userRepositoryProvider),
  );
}

/// Provider for CheckLoanEligibilityUseCase
@riverpod
CheckLoanEligibilityUseCase checkLoanEligibilityUseCase(CheckLoanEligibilityUseCaseRef ref) {
  return CheckLoanEligibilityUseCase(
    ref.watch(transactionRepositoryProvider),
    ref.watch(fundRepositoryProvider),
  );
}

/// Provider for ProcessTransactionUseCase
@riverpod
ProcessTransactionUseCase processTransactionUseCase(ProcessTransactionUseCaseRef ref) {
  return ProcessTransactionUseCase(ref.watch(transactionRepositoryProvider));
}

/// Provider for ApproveTransactionUseCase
@riverpod
ApproveTransactionUseCase approveTransactionUseCase(ApproveTransactionUseCaseRef ref) {
  return ApproveTransactionUseCase(ref.watch(transactionRepositoryProvider));
}

/// Provider for RejectTransactionUseCase
@riverpod
RejectTransactionUseCase rejectTransactionUseCase(RejectTransactionUseCaseRef ref) {
  return RejectTransactionUseCase(ref.watch(transactionRepositoryProvider));
}

/// Provider for RequestLoanUseCase
@riverpod
RequestLoanUseCase requestLoanUseCase(RequestLoanUseCaseRef ref) {
  return RequestLoanUseCase(
    ref.watch(transactionRepositoryProvider),
    ref.watch(checkLoanEligibilityUseCaseProvider),
  );
}

/// Provider for RepayLoanUseCase
@riverpod
RepayLoanUseCase repayLoanUseCase(RepayLoanUseCaseRef ref) {
  return RepayLoanUseCase(ref.watch(transactionRepositoryProvider));
}

/// Provider for ApproveLoanUseCase
@riverpod
ApproveLoanUseCase approveLoanUseCase(ApproveLoanUseCaseRef ref) {
  return ApproveLoanUseCase(
    ref.watch(transactionRepositoryProvider),
    ref.watch(fundRepositoryProvider),
  );
}

/// Provider for user's transactions
@riverpod
Future<List<TransactionModel>> userTransactions(
  UserTransactionsRef ref,
  String uid,
) async {
  final transactionRepo = ref.watch(transactionRepositoryProvider);
  final result = await transactionRepo.getUserTransactions(uid);
  
  return result.fold(
    (failure) => [],
    (transactions) => transactions,
  );
}

/// Provider for pending transactions (admin only)
@riverpod
Future<List<TransactionModel>> pendingTransactions(
  PendingTransactionsRef ref,
) async {
  final transactionRepo = ref.watch(transactionRepositoryProvider);
  final result = await transactionRepo.getPendingTransactions();
  
  return result.fold(
    (failure) => [],
    (transactions) => transactions,
  );
}

/// Provider for pending transactions stream (real-time for admin)
@riverpod
Stream<List<TransactionModel>> pendingTransactionsStream(
  PendingTransactionsStreamRef ref,
) async* {
  final transactionRepo = ref.watch(transactionRepositoryProvider);
  
  await for (final result in transactionRepo.watchPendingTransactions()) {
    yield result.fold(
      (failure) => [],
      (transactions) => transactions,
    );
  }
}

/// Provider for transactions by fund
@riverpod
Future<List<TransactionModel>> transactionsByFund(
  TransactionsByFundRef ref,
  String fundId,
) async {
  final transactionRepo = ref.watch(transactionRepositoryProvider);
  final result = await transactionRepo.getTransactionsByFund(fundId);
  
  return result.fold(
    (failure) => [],
    (transactions) => transactions,
  );
}

/// Transaction state notifier for handling transaction actions
/// 
/// This notifier bridges the UI with the financial use cases,
/// providing methods for processing transactions, managing loans,
/// and handling approval workflows.
@riverpod
class TransactionNotifier extends _$TransactionNotifier {
  @override
  FutureOr<void> build() {
    // Initialize - no initial state needed
  }

  /// Process a transaction (create payment, expense, etc.)
  /// 
  /// Uses ProcessTransactionUseCase to validate and create the transaction.
  /// Returns transaction ID on success, null on failure.
  Future<String?> processTransaction(TransactionParams params) async {
    state = const AsyncLoading();
    
    final useCase = ref.read(processTransactionUseCaseProvider);
    final result = await useCase(params);
    
    return result.fold(
      (failure) {
        state = AsyncError(_mapFailureToMessage(failure), StackTrace.current);
        return null;
      },
      (transactionId) {
        state = const AsyncData(null);
        ref.invalidate(pendingTransactionsProvider);
        return transactionId;
      },
    );
  }

  /// Request a loan
  /// 
  /// Uses RequestLoanUseCase to validate eligibility and create loan request.
  /// Returns transaction ID on success, null on failure.
  Future<String?> requestLoan(RequestLoanParams params) async {
    state = const AsyncLoading();
    
    final useCase = ref.read(requestLoanUseCaseProvider);
    final result = await useCase(params);
    
    return result.fold(
      (failure) {
        state = AsyncError(_mapFailureToMessage(failure), StackTrace.current);
        return null;
      },
      (transactionId) {
        state = const AsyncData(null);
        ref.invalidate(pendingTransactionsProvider);
        return transactionId;
      },
    );
  }

  /// Repay a loan
  /// 
  /// Uses RepayLoanUseCase to process loan repayment with atomic balance updates.
  /// Returns transaction ID on success, null on failure.
  Future<String?> repayLoan(RepayLoanParams params) async {
    state = const AsyncLoading();
    
    final useCase = ref.read(repayLoanUseCaseProvider);
    final result = await useCase(params);
    
    return result.fold(
      (failure) {
        state = AsyncError(_mapFailureToMessage(failure), StackTrace.current);
        return null;
      },
      (transactionId) {
        state = const AsyncData(null);
        ref.invalidate(userTransactionsProvider(params.userId));
        return transactionId;
      },
    );
  }

  /// Approve a transaction
  /// 
  /// Uses ApproveTransactionUseCase to approve pending transactions.
  /// Returns true on success, false on failure.
  Future<bool> approveTransaction({
    required String transactionId,
    required String adminId,
  }) async {
    state = const AsyncLoading();
    
    final useCase = ref.read(approveTransactionUseCaseProvider);
    final result = await useCase(ApproveTransactionParams(
      transactionId: transactionId,
      adminId: adminId,
    ));
    
    return result.fold(
      (failure) {
        state = AsyncError(_mapFailureToMessage(failure), StackTrace.current);
        return false;
      },
      (_) {
        state = const AsyncData(null);
        ref.invalidate(pendingTransactionsProvider);
        return true;
      },
    );
  }

  /// Approve a loan request with schedule creation
  /// 
  /// Uses ApproveLoanUseCase to approve loan requests and create payment schedule.
  /// Returns true on success, false on failure.
  Future<bool> approveLoan({
    required String transactionId,
    required String adminId,
  }) async {
    state = const AsyncLoading();
    
    final useCase = ref.read(approveLoanUseCaseProvider);
    final result = await useCase(ApproveLoanParams(
      transactionId: transactionId,
      adminId: adminId,
    ));
    
    return result.fold(
      (failure) {
        state = AsyncError(_mapFailureToMessage(failure), StackTrace.current);
        return false;
      },
      (_) {
        state = const AsyncData(null);
        ref.invalidate(pendingTransactionsProvider);
        return true;
      },
    );
  }

  /// Reject a transaction
  /// 
  /// Uses RejectTransactionUseCase to reject pending transactions.
  /// Returns true on success, false on failure.
  Future<bool> rejectTransaction({
    required String transactionId,
    required String adminId,
    required String reason,
  }) async {
    state = const AsyncLoading();
    
    final useCase = ref.read(rejectTransactionUseCaseProvider);
    final result = await useCase(RejectTransactionParams(
      transactionId: transactionId,
      adminId: adminId,
      reason: reason,
    ));
    
    return result.fold(
      (failure) {
        state = AsyncError(_mapFailureToMessage(failure), StackTrace.current);
        return false;
      },
      (_) {
        state = const AsyncData(null);
        ref.invalidate(pendingTransactionsProvider);
        return true;
      },
    );
  }

  /// Map Failure objects to user-friendly error messages
  String _mapFailureToMessage(Failure failure) {
    if (failure is ServerFailure) {
      return failure.message;
    } else if (failure is NetworkFailure) {
      return 'Network error. Please check your connection.';
    } else if (failure is ValidationFailure) {
      return failure.message;
    } else if (failure is NotFoundFailure) {
      return 'Resource not found.';
    } else if (failure is AuthFailure) {
      return 'Unauthorized access.';
    } else {
      return failure.message;
    }
  }
}
