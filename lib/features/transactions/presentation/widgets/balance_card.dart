import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mansour_family/features/funds/presentation/providers/wallet_provider.dart';

/// BalanceCard Widget
/// 
/// Displays the user's current balance and loan debt in a modern card
/// with a gradient background (Gold/Olive theme).
/// 
/// Uses WalletProvider to listen to real-time balance updates.
class BalanceCard extends ConsumerWidget {
  const BalanceCard({
    super.key,
    required this.uid,
    this.fundId,
  });

  final String uid;
  final String? fundId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;

    // Calculate total balance and debt across all funds
    final userWalletsAsync = ref.watch(userWalletsProvider(uid));

    final totalBalanceAsync = userWalletsAsync.whenData(
      (wallets) => wallets.fold<double>(
        0.0,
        (sum, wallet) => sum + wallet.balance,
      ),
    );
    final totalDebtAsync = userWalletsAsync.whenData(
      (wallets) => wallets.fold<double>(
        0.0,
        (sum, wallet) => sum + wallet.loanDebt,
      ),
    );

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            theme.colorScheme.primary.withValues(alpha: 0.9),
            theme.colorScheme.primary.withValues(alpha: 0.7),
            theme.colorScheme.secondary.withValues(alpha: 0.8),
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: theme.colorScheme.primary.withValues(alpha: 0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              children: [
                Icon(
                  Icons.account_balance_wallet_outlined,
                  color: theme.colorScheme.onPrimary,
                  size: 28,
                ),
                const SizedBox(width: 12),
                Text(
                  'Wallet Balance',
                  style: textTheme.titleLarge?.copyWith(
                    color: theme.colorScheme.onPrimary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Current Balance
            _BalanceRow(
              label: 'Current Balance',
              value: totalBalanceAsync.value ?? 0.0,
              icon: Icons.trending_up,
              iconColor: Colors.green.shade300,
              valueColor: Colors.green.shade100,
              textTheme: textTheme,
            ),
            const SizedBox(height: 16),

            // Loan Debt
            _BalanceRow(
              label: 'Loan Debt',
              value: totalDebtAsync.value ?? 0.0,
              icon: Icons.trending_down,
              iconColor: Colors.orange.shade300,
              valueColor: Colors.orange.shade100,
              textTheme: textTheme,
            ),
          ],
        ),
      ),
    );
  }
}

/// Internal widget for displaying a balance row
class _BalanceRow extends StatelessWidget {
  const _BalanceRow({
    required this.label,
    required this.value,
    required this.icon,
    required this.iconColor,
    required this.valueColor,
    required this.textTheme,
  });

  final String label;
  final double value;
  final IconData icon;
  final Color iconColor;
  final Color valueColor;
  final TextTheme textTheme;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: iconColor.withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            icon,
            color: iconColor,
            size: 24,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: textTheme.bodyMedium?.copyWith(
                  color: Colors.white70,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'JOD ${value.toStringAsFixed(2)}',
                style: textTheme.headlineSmall?.copyWith(
                  color: valueColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 24,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
