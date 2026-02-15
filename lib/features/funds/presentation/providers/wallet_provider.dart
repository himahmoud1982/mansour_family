import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:mansour_family/core/error/failures.dart';
import 'package:mansour_family/features/funds/data/models/wallet_model.dart';
import 'package:mansour_family/features/funds/presentation/providers/fund_provider.dart';

part 'wallet_provider.g.dart';

/// Provider for user's wallets
@riverpod
Future<List<WalletModel>> userWallets(Ref ref, String uid) async {
  final fundRepo = ref.watch(fundRepositoryProvider);
  final result = await fundRepo.getUserWallets(uid);
  
  return result.fold(
    (failure) => [],
    (wallets) => wallets,
  );
}

/// Provider for specific user wallet
@riverpod
Future<WalletModel?> userWallet(
  Ref ref, {
  required String uid,
  required String fundId,
}) async {
  final fundRepo = ref.watch(fundRepositoryProvider);
  final result = await fundRepo.getUserWallet(uid: uid, fundId: fundId);
  
  return result.fold(
    (failure) => null,
    (wallet) => wallet,
  );
}

/// Provider for wallet stream (real-time updates)
/// 
/// This provider subscribes to the wallet stream from the repository
/// to keep the UI balance updated in real-time.
@riverpod
Stream<WalletModel?> walletStream(
  Ref ref, {
  required String uid,
  required String fundId,
}) async* {
  final fundRepo = ref.watch(fundRepositoryProvider);
  
  // Since watchFund returns FundModel, we need to get the wallet separately
  // We'll poll for wallet updates periodically
  while (true) {
    final result = await fundRepo.getUserWallet(uid: uid, fundId: fundId);
    yield result.fold(
      (failure) => null,
      (wallet) => wallet,
    );
    // Wait for 2 seconds before next poll
    await Future.delayed(const Duration(seconds: 2));
  }
}

/// Provider for suspended wallets (admin only)
@riverpod
Future<List<Map<String, dynamic>>> suspendedWallets(
  Ref ref,
) async {
  final fundRepo = ref.watch(fundRepositoryProvider);
  final result = await fundRepo.getSuspendedWallets();
  
  return result.fold(
    (failure) => [],
    (wallets) => wallets,
  );
}

/// Wallet state notifier for handling wallet actions
/// 
/// This notifier bridges the UI with wallet operations,
/// providing methods for updating wallet balances and managing wallet state.
@riverpod
class WalletNotifier extends _$WalletNotifier {
  @override
  FutureOr<void> build() {
    // Initialize - no initial state needed
  }

  /// Update wallet balance
  /// 
  /// Updates the wallet balance for a specific user and fund.
  /// Returns true on success, false on failure.
  Future<bool> updateWalletBalance({
    required String uid,
    required String fundId,
    required double amount,
  }) async {
    state = const AsyncLoading();
    
    final fundRepo = ref.read(fundRepositoryProvider);
    final result = await fundRepo.updateWalletBalance(
      uid: uid,
      fundId: fundId,
      amount: amount,
    );
    
    return result.fold(
      (failure) {
        state = AsyncError(_mapFailureToMessage(failure), StackTrace.current);
        return false;
      },
      (_) {
        state = const AsyncData(null);
        // Invalidate wallet providers to refresh data
        ref.invalidate(userWalletsProvider(uid));
        ref.invalidate(userWalletProvider(uid: uid, fundId: fundId));
        return true;
      },
    );
  }

  /// Suspend wallet (3-month rule)
  /// 
  /// Suspends a wallet for a user who hasn't contributed in 3 months.
  /// Returns true on success, false on failure.
  Future<bool> suspendWallet({
    required String uid,
    required String fundId,
  }) async {
    state = const AsyncLoading();
    
    final fundRepo = ref.read(fundRepositoryProvider);
    final result = await fundRepo.suspendWallet(uid: uid, fundId: fundId);
    
    return result.fold(
      (failure) {
        state = AsyncError(_mapFailureToMessage(failure), StackTrace.current);
        return false;
      },
      (_) {
        state = const AsyncData(null);
        // Invalidate wallet providers to refresh data
        ref.invalidate(userWalletsProvider(uid));
        ref.invalidate(userWalletProvider(uid: uid, fundId: fundId));
        ref.invalidate(suspendedWalletsProvider);
        return true;
      },
    );
  }

  /// Get total balance across all funds for a user
  /// 
  /// Calculates the sum of wallet balances across all funds.
  /// Returns total balance on success, 0.0 on failure.
  Future<double> getTotalBalance(String uid) async {
    final fundRepo = ref.read(fundRepositoryProvider);
    final result = await fundRepo.getUserWallets(uid);
    
    return result.fold(
      (failure) => 0.0,
      (wallets) => wallets.fold<double>(
        0.0,
        (sum, wallet) => sum + wallet.balance,
      ),
    );
  }

  /// Get total loan debt across all funds for a user
  /// 
  /// Calculates the sum of loan debts across all funds.
  /// Returns total debt on success, 0.0 on failure.
  Future<double> getTotalLoanDebt(String uid) async {
    final fundRepo = ref.read(fundRepositoryProvider);
    final result = await fundRepo.getUserWallets(uid);
    
    return result.fold(
      (failure) => 0.0,
      (wallets) => wallets.fold<double>(
        0.0,
        (sum, wallet) => sum + wallet.loanDebt,
      ),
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
      return 'Wallet not found.';
    } else if (failure is AuthFailure) {
      return 'Unauthorized access.';
    } else {
      return failure.message;
    }
  }
}
