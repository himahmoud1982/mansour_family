import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:mansour_family/core/error/failures.dart';
import 'package:mansour_family/features/funds/data/models/fund_model.dart';
import 'package:mansour_family/features/funds/data/repositories/fund_repository_impl.dart';
import 'package:mansour_family/features/funds/domain/repositories/fund_repository.dart';

part 'fund_provider.g.dart';

/// Provider for FundRepository instance
@riverpod
FundRepository fundRepository(FundRepositoryRef ref) {
  return FundRepositoryImpl();
}

/// Provider for all funds
@riverpod
Future<List<FundModel>> allFunds(AllFundsRef ref) async {
  final fundRepo = ref.watch(fundRepositoryProvider);
  final result = await fundRepo.getAllFunds();
  
  return result.fold(
    (failure) => [],
    (funds) => funds,
  );
}

/// Provider for specific fund by ID
@riverpod
Future<FundModel?> fundById(FundByIdRef ref, String fundId) async {
  final fundRepo = ref.watch(fundRepositoryProvider);
  final result = await fundRepo.getFundById(fundId);
  
  return result.fold(
    (failure) => null,
    (fund) => fund,
  );
}

/// Provider for fund stream (real-time updates)
/// 
/// This provider subscribes to the fund stream from the repository
/// to keep the UI fund data updated in real-time.
@riverpod
Stream<FundModel?> fundStream(
  FundStreamRef ref,
  String fundId,
) async* {
  final fundRepo = ref.watch(fundRepositoryProvider);
  
  await for (final result in fundRepo.watchFund(fundId)) {
    yield result.fold(
      (failure) => null,
      (fund) => fund,
    );
  }
}

/// Fund state notifier for handling fund actions
/// 
/// This notifier bridges the UI with fund operations,
/// providing methods for creating, updating, and managing funds.
@riverpod
class FundNotifier extends _$FundNotifier {
  @override
  FutureOr<void> build() {
    // Initialize - no initial state needed
  }

  /// Create new fund
  /// 
  /// Creates a new fund with the provided details.
  /// Returns true on success, false on failure.
  Future<bool> createFund(FundModel fund) async {
    state = const AsyncLoading();
    
    final fundRepo = ref.read(fundRepositoryProvider);
    final result = await fundRepo.createFund(fund);
    
    return result.fold(
      (failure) {
        state = AsyncError(_mapFailureToMessage(failure), StackTrace.current);
        return false;
      },
      (_) {
        state = const AsyncData(null);
        // Invalidate funds list to refresh
        ref.invalidate(allFundsProvider);
        return true;
      },
    );
  }

  /// Update fund
  /// 
  /// Updates an existing fund with new details.
  /// Returns true on success, false on failure.
  Future<bool> updateFund(FundModel fund) async {
    state = const AsyncLoading();
    
    final fundRepo = ref.read(fundRepositoryProvider);
    final result = await fundRepo.updateFund(fund);
    
    return result.fold(
      (failure) {
        state = AsyncError(_mapFailureToMessage(failure), StackTrace.current);
        return false;
      },
      (_) {
        state = const AsyncData(null);
        ref.invalidate(allFundsProvider);
        ref.invalidate(fundByIdProvider(fund.fundId));
        return true;
      },
    );
  }

  /// Delete fund
  /// 
  /// Deletes a fund by ID.
  /// Returns true on success, false on failure.
  Future<bool> deleteFund(String fundId) async {
    state = const AsyncLoading();
    
    final fundRepo = ref.read(fundRepositoryProvider);
    final result = await fundRepo.deleteFund(fundId);
    
    return result.fold(
      (failure) {
        state = AsyncError(_mapFailureToMessage(failure), StackTrace.current);
        return false;
      },
      (_) {
        state = const AsyncData(null);
        ref.invalidate(allFundsProvider);
        return true;
      },
    );
  }

    /// Get lending funds
    /// 
    /// Returns all funds that have lending capability enabled.
    /// Uses modular FundConfig.canLend instead of rigid FundType.
    Future<List<FundModel>> getLendingFunds() async {
      final fundRepo = ref.read(fundRepositoryProvider);
      final result = await fundRepo.getAllFunds();
      
      return result.fold(
        (failure) => [],
        (funds) => funds.where((fund) => fund.config.canLend).toList(),
      );
    }

    /// Get mandatory funds
    /// 
    /// Returns all funds that have mandatory fees enabled.
    /// Uses modular FundConfig.hasMandatoryFee instead of FundRules.isMandatory.
    Future<List<FundModel>> getMandatoryFunds() async {
      final fundRepo = ref.read(fundRepositoryProvider);
      final result = await fundRepo.getAllFunds();
      
      return result.fold(
        (failure) => [],
        (funds) => funds.where((fund) => fund.config.hasMandatoryFee).toList(),
      );
    }

    /// Get funds that allow donations
    /// 
    /// Returns all funds that accept donations.
    /// Uses modular FundConfig.allowDonations.
    Future<List<FundModel>> getDonationFunds() async {
      final fundRepo = ref.read(fundRepositoryProvider);
      final result = await fundRepo.getAllFunds();
      
      return result.fold(
        (failure) => [],
        (funds) => funds.where((fund) => fund.config.allowDonations).toList(),
      );
    }

    /// Get funds that distribute profits
    /// 
    /// Returns all funds that distribute profits to members.
    /// Uses modular FundConfig.distributesProfits.
    Future<List<FundModel>> getProfitSharingFunds() async {
      final fundRepo = ref.read(fundRepositoryProvider);
      final result = await fundRepo.getAllFunds();
      
      return result.fold(
        (failure) => [],
        (funds) => funds.where((fund) => fund.config.distributesProfits).toList(),
      );
    }

    /// Get funds that require guarantors for loans
    /// 
    /// Returns all funds where loans require a guarantor.
    /// Uses modular FundConfig.requiresGuarantor.
    Future<List<FundModel>> getGuarantorRequiredFunds() async {
      final fundRepo = ref.read(fundRepositoryProvider);
      final result = await fundRepo.getAllFunds();
      
      return result.fold(
        (failure) => [],
        (funds) => funds.where((fund) => fund.config.requiresGuarantor).toList(),
      );
    }

  /// Get total balance across all funds
  /// 
  /// Calculates the sum of all fund balances.
  /// Returns total balance on success, 0.0 on failure.
  Future<double> getTotalFundBalance() async {
    final fundRepo = ref.read(fundRepositoryProvider);
    final result = await fundRepo.getAllFunds();
    
    return result.fold(
      (failure) => 0.0,
      (funds) => funds.fold<double>(
        0.0,
        (sum, fund) => sum + fund.financials.totalBalance,
      ),
    );
  }

  /// Get total debt across all funds
  /// 
  /// Calculates the sum of all fund debts.
  /// Returns total debt on success, 0.0 on failure.
  Future<double> getTotalFundDebt() async {
    final fundRepo = ref.read(fundRepositoryProvider);
    final result = await fundRepo.getAllFunds();
    
    return result.fold(
      (failure) => 0.0,
      (funds) => funds.fold<double>(
        0.0,
        (sum, fund) => sum + fund.financials.totalDebt,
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
      return 'Fund not found.';
    } else if (failure is AuthFailure) {
      return 'Unauthorized access.';
    } else {
      return failure.message;
    }
  }
}
