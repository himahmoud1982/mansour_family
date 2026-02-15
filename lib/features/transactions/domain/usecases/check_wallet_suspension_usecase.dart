import 'package:fpdart/fpdart.dart';
import 'package:mansour_family/core/error/failures.dart';
import 'package:mansour_family/features/funds/data/models/wallet_model.dart';
import 'package:mansour_family/features/funds/domain/repositories/fund_repository.dart';
import 'package:mansour_family/features/user/data/models/user_model.dart';
import 'package:mansour_family/features/user/domain/repositories/user_repository.dart';

/// Use case to check and suspend wallets based on the 3-month rule
///
/// This use case checks all wallets and suspends users who haven't made
/// a payment in the last 90 days. The suspension rule:
/// - If lastPaymentDate is older than 90 days AND balance < 0, suspend the user
/// - Updates user's accountStatus to 'banned' (suspended)
class CheckWalletSuspensionUseCase {
  final FundRepository _fundRepository;
  final UserRepository _userRepository;

  CheckWalletSuspensionUseCase(
    this._fundRepository,
    this._userRepository,
  );

  /// Check all wallets and suspend users who violate the 3-month rule
  ///
  /// Returns a map containing:
  /// - 'suspendedCount': Number of users suspended
  /// - 'suspendedUsers': List of suspended user IDs
  Future<Either<Failure, Map<String, dynamic>>> call() async {
    try {
      // Get all users to check their wallets
      final usersResult = await _userRepository.getAllUsers();

      return usersResult.fold(
        (failure) => Left(failure),
        (users) async {
          int suspendedCount = 0;
          final List<String> suspendedUserIds = [];

          // Process each user
          for (final user in users) {
            // Skip if user is already suspended
            if (user.accessControl.isSuspended) {
              continue;
            }

            // Get user's wallets
            final walletsResult = await _fundRepository.getUserWallets(user.uid);

            await walletsResult.fold(
              (failure) async {
                // Skip if wallets not found, log error
                print('Error fetching wallets for user ${user.uid}: ${failure.toString()}');
              },
              (wallets) async {
                // Check each wallet for suspension eligibility
                bool shouldSuspendUser = false;

                for (final wallet in wallets) {
                  if (shouldSuspendWallet(wallet)) {
                    shouldSuspendUser = true;
                    // Suspend the wallet
                    await _fundRepository.suspendWallet(
                      uid: user.uid,
                      fundId: wallet.fundId,
                    );
                  }
                }

                // If any wallet should be suspended, suspend the user
                if (shouldSuspendUser) {
                  final updatedUser = user.copyWith(
                    accessControl: user.accessControl.copyWith(
                      isSuspended: true,
                    ),
                    systemMeta: user.systemMeta.copyWith(
                      updatedAt: DateTime.now(),
                    ),
                  );

                  final updateResult = await _userRepository.updateUser(updatedUser);

                  updateResult.fold(
                    (failure) {
                      print('Error suspending user ${user.uid}: ${failure.toString()}');
                    },
                    (_) {
                      suspendedCount++;
                      suspendedUserIds.add(user.uid);
                      print('User ${user.uid} suspended successfully');
                    },
                  );
                }
              },
            );
          }

          return Right({
            'suspendedCount': suspendedCount,
            'suspendedUsers': suspendedUserIds,
          });
        },
      );
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  /// Check if a specific wallet should be suspended based on the 3-month rule
  ///
  /// Parameters:
  /// - [wallet]: The wallet to check
  ///
  /// Returns true if the wallet should be suspended
  bool shouldSuspendWallet(WalletModel wallet) {
    // Skip if wallet is already suspended or exempt
    if (wallet.status == WalletStatus.suspended ||
        wallet.status == WalletStatus.exempt) {
      return false;
    }

    // Check if last payment date exists
    final lastPaymentDate = wallet.stats.lastPaymentDate;
    if (lastPaymentDate == null) {
      // No payment history - check if balance is negative
      return wallet.balance < 0;
    }

    // Calculate days since last payment
    final daysSinceLastPayment = DateTime.now().difference(lastPaymentDate).inDays;

    // 3-month rule: 90 days without payment AND negative balance
    return daysSinceLastPayment >= 90 && wallet.balance < 0;
  }
}
