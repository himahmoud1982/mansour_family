import 'package:fpdart/fpdart.dart';
import 'package:mansour_family/core/error/failures.dart';
import 'package:mansour_family/features/funds/data/models/fund_model.dart';
import 'package:mansour_family/features/funds/data/models/wallet_model.dart';

/// Fund Repository Interface
abstract class FundRepository {
  /// Get all funds
  Future<Either<Failure, List<FundModel>>> getAllFunds();
  
  /// Get fund by ID
  Future<Either<Failure, FundModel>> getFundById(String fundId);
  
  /// Create new fund
  Future<Either<Failure, void>> createFund(FundModel fund);
  
  /// Update fund
  Future<Either<Failure, void>> updateFund(FundModel fund);
  
  /// Delete fund
  Future<Either<Failure, void>> deleteFund(String fundId);
  
  /// Get user's wallet for a specific fund
  Future<Either<Failure, WalletModel>> getUserWallet({
    required String uid,
    required String fundId,
  });
  
  /// Get all wallets for a user
  Future<Either<Failure, List<WalletModel>>> getUserWallets(String uid);
  
  /// Update wallet balance
  Future<Either<Failure, void>> updateWalletBalance({
    required String uid,
    required String fundId,
    required double amount,
  });
  
  /// Suspend wallet (3-month rule)
  Future<Either<Failure, void>> suspendWallet({
    required String uid,
    required String fundId,
  });
  
  /// Get all suspended wallets
  Future<Either<Failure, List<Map<String, dynamic>>>> getSuspendedWallets();
  
  /// Listen to fund changes
  Stream<Either<Failure, FundModel>> watchFund(String fundId);
}
