import 'package:fpdart/fpdart.dart';
import 'package:mansour_family/core/error/failures.dart';
import 'package:mansour_family/features/funds/data/models/wallet_model.dart';
import 'package:mansour_family/features/transactions/data/models/transaction_model.dart';

/// Transaction Repository Interface
abstract class TransactionRepository {
  /// Create new transaction
  Future<Either<Failure, String>> createTransaction(TransactionModel transaction);
  
  /// Get transaction by ID
  Future<Either<Failure, TransactionModel>> getTransactionById(String transactionId);
  
  /// Get all transactions for a user
  Future<Either<Failure, List<TransactionModel>>> getUserTransactions(String uid);
  
  /// Get pending transactions (for admin approval)
  Future<Either<Failure, List<TransactionModel>>> getPendingTransactions();
  
  /// Approve transaction
  Future<Either<Failure, void>> approveTransaction({
    required String transactionId,
    required String adminId,
  });

  /// Approve loan request with schedule creation
  /// 
  /// This method approves a loan request transaction and creates a loan schedule
  /// with monthly installments. It atomically updates:
  /// - Transaction status to 'approved'
  /// - Wallet balance (increases by loan amount)
  /// - Loan debt (increases by loan amount)
  /// - Loan schedule (adds monthly installments)
  /// 
  /// Parameters:
  /// - [transactionId]: ID of the loan request transaction
  /// - [adminId]: ID of the admin approving the loan
  /// - [loanSchedule]: List of loan schedule items with due dates and amounts
  /// 
  /// Returns void on success
  Future<Either<Failure, void>> approveLoanWithSchedule({
    required String transactionId,
    required String adminId,
    required List<LoanScheduleItemModel> loanSchedule,
  });

  /// Reject transaction
  Future<Either<Failure, void>> rejectTransaction({
    required String transactionId,
    required String adminId,
    required String reason,
  });
  
  /// Get transactions by fund
  Future<Either<Failure, List<TransactionModel>>> getTransactionsByFund(String fundId);
  
  /// Get transactions by type
  Future<Either<Failure, List<TransactionModel>>> getTransactionsByType(
    TransactionType type,
  );
  
  /// Listen to pending transactions (real-time for admin)
  Stream<Either<Failure, List<TransactionModel>>> watchPendingTransactions();

  /// Batch Operations
  /// Create multiple transactions in a single batch operation
  /// Returns list of transaction IDs
  Future<Either<Failure, List<String>>> createBatchTransactions(
    List<TransactionModel> transactions,
  );

  /// Deduct monthly subscription from all active members at once
  /// 
  /// Parameters:
  /// - [fundId]: Fund ID to deduct subscription for
  /// - [adminId]: Admin ID performing the action
  /// - [month]: Month to deduct for (default: current month)
  /// - [year]: Year to deduct for (default: current year)
  /// 
  /// Returns number of affected users
  Future<Either<Failure, int>> batchDeductMonthlySubscription({
    required String fundId,
    required String adminId,
    int? month,
    int? year,
  });

  /// Batch approve multiple transactions
  /// 
  /// Parameters:
  /// - [transactionIds]: List of transaction IDs to approve
  /// - [adminId]: Admin ID performing the action
  /// 
  /// Returns number of approved transactions
  Future<Either<Failure, int>> batchApproveTransactions({
    required List<String> transactionIds,
    required String adminId,
  });

  /// Batch reject multiple transactions
  /// 
  /// Parameters:
  /// - [transactionIds]: List of transaction IDs to reject
  /// - [adminId]: Admin ID performing the action
  /// - [reason]: Rejection reason
  /// 
  /// Returns number of rejected transactions
  Future<Either<Failure, int>> batchRejectTransactions({
    required List<String> transactionIds,
    required String adminId,
    required String reason,
  });

  /// Get consecutive contribution history for loan eligibility check
  /// 
  /// This method retrieves approved deposit transactions for a user,
  /// optionally filtered by fund, to determine loan eligibility based on
  /// the 3-month consecutive contribution rule.
  /// 
  /// Parameters:
  /// - [uid]: User ID to get contribution history for
  /// - [fundId]: Optional fund ID to filter contributions by specific fund
  /// 
  /// Returns list of approved deposit transactions sorted by date (newest first)
  Future<Either<Failure, List<TransactionModel>>> getConsecutiveContributions({
    required String uid,
    String? fundId,
  });

  /// Create a system transaction (auto-approved, no approval workflow)
  /// 
  /// This method creates a transaction that is automatically approved and
  /// updates the wallet balance atomically. Used for automated operations
  /// like monthly fee deductions.
  /// 
  /// Parameters:
  /// - [transaction]: Transaction model to create
  /// 
  /// Returns transaction ID on success
  Future<Either<Failure, String>> createSystemTransaction(
    TransactionModel transaction,
  );

  /// Get last N payments for a user
  /// 
  /// This method retrieves the most recent payment transactions for a user,
  /// optionally filtered by fund and transaction type.
  /// 
  /// Parameters:
  /// - [uid]: User ID to get payments for
  /// - [limit]: Maximum number of payments to retrieve
  /// - [fundId]: Optional fund ID to filter payments by specific fund
  /// - [transactionType]: Optional transaction type to filter by
  /// 
  /// Returns list of payment transactions sorted by date (newest first)
  Future<Either<Failure, List<TransactionModel>>> getLastPayments({
    required String uid,
    required int limit,
    String? fundId,
    TransactionType? transactionType,
  });
}
