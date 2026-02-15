import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mansour_family/core/routes/app_router.dart';
import 'package:mansour_family/features/transactions/presentation/providers/transaction_provider.dart';
import 'package:mansour_family/features/transactions/presentation/screens/payment_screen.dart';
import 'package:mansour_family/features/transactions/presentation/screens/loan_request_screen.dart';
import 'package:mansour_family/features/transactions/presentation/widgets/balance_card.dart';
import 'package:mansour_family/features/transactions/presentation/widgets/transaction_tile.dart';
import 'package:mansour_family/features/user/presentation/providers/user_provider.dart';
import 'package:mansour_family/features/user/data/models/user_model.dart';
import 'package:mansour_family/features/funds/presentation/providers/wallet_provider.dart';
import 'package:mansour_family/features/auth/presentation/providers/auth_provider.dart';

/// UserDashboardScreen
/// 
/// The main user dashboard displaying wallet balance, quick actions,
/// and recent transaction history.
/// 
/// Structure:
/// - Scaffold with RefreshIndicator
/// - Header: Welcome message + BalanceCard
/// - Quick Actions: Row of buttons (Pay, Request Loan - placeholders)
/// - Recent History: List of TransactionTiles (limit to last 5)
/// 
/// Integration:
/// - Uses ConsumerWidget (Riverpod)
/// - Calls ref.read(transactionProvider.notifier).fetchRecentTransactions() on load
/// - Temporary mock: hardcoded testUserId for visualization
class UserDashboardScreen extends ConsumerStatefulWidget {
  const UserDashboardScreen({super.key});

  @override
  ConsumerState<UserDashboardScreen> createState() => _UserDashboardScreenState();
}

class _UserDashboardScreenState extends ConsumerState<UserDashboardScreen> {
  @override
  void initState() {
    super.initState();
    // Recent transactions and wallet data will be watched in the build method
  }

  Future<void> _refreshData(String userId) async {
    // Refresh transactions
    ref.invalidate(userTransactionsProvider(userId));
    // Refresh wallet data
    ref.invalidate(userWalletsProvider(userId));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;

    // Watch current user for auth and dynamic data
    final currentUser = ref.watch(currentUserProvider);
    final userId = currentUser?.uid ?? 'test_user_123'; // Fallback to mock if not logged in

    // Watch user data for welcome message
    final userDataAsync = ref.watch(currentUserDataProvider);

    // Watch transactions
    final transactionsAsync = ref.watch(userTransactionsProvider(userId));

    return Scaffold(
      body: RefreshIndicator(
        onRefresh: () => _refreshData(userId),
        color: theme.colorScheme.primary,
        child: CustomScrollView(
          slivers: [
            // App Bar
            SliverAppBar(
              expandedHeight: 120,
              floating: false,
              pinned: true,
              flexibleSpace: FlexibleSpaceBar(
                title: Text(
                  'Dashboard',
                  style: textTheme.titleLarge?.copyWith(
                    color: theme.colorScheme.onPrimary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                background: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        theme.colorScheme.primary,
                        theme.colorScheme.secondary,
                      ],
                    ),
                  ),
                ),
              ),
              actions: [
                IconButton(
                  icon: const Icon(Icons.notifications_outlined),
                  onPressed: () {
                    // TODO: Navigate to notifications
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.settings_outlined),
                  onPressed: () {
                    // TODO: Navigate to settings
                  },
                ),
              ],
            ),

            // Main Content
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Welcome Message
                    userDataAsync.when(
                      data: (user) => _buildWelcomeMessage(
                        context,
                        user?.displayName ?? 'Welcome back!',
                      ),
                      loading: () => const Center(
                        child: CircularProgressIndicator(),
                      ),
                      error: (_, __) => _buildWelcomeMessage(
                        context,
                        'Welcome back!',
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Balance Card
                    BalanceCard(uid: userId),
                    const SizedBox(height: 24),

                    // My Funds Card
                    _buildMyFundsCard(context),
                    const SizedBox(height: 24),

                    // Quick Actions
                    _buildQuickActions(context),
                    const SizedBox(height: 24),

                    // Recent Transactions Header
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Recent Transactions',
                          style: textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            // TODO: Navigate to all transactions
                          },
                          child: const Text('View All'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Recent Transactions List
                    transactionsAsync.when(
                      data: (transactions) {
                        if (transactions.isEmpty) {
                          return _buildEmptyState(context);
                        }

                        // Limit to last 5 transactions
                        final recentTransactions = transactions.take(5).toList();

                        return Column(
                          children: recentTransactions.map((transaction) {
                            return TransactionTile(
                              transaction: transaction,
                              onTap: () {
                                // TODO: Navigate to transaction details
                              },
                            );
                          }).toList(),
                        );
                      },
                      loading: () => const Center(
                        child: Padding(
                          padding: EdgeInsets.all(32),
                          child: CircularProgressIndicator(),
                        ),
                      ),
                      error: (error, _) => Center(
                        child: Padding(
                          padding: const EdgeInsets.all(32),
                          child: Column(
                            children: [
                              Icon(
                                Icons.error_outline,
                                size: 48,
                                color: Colors.red.shade300,
                              ),
                              const SizedBox(height: 16),
                              Text(
                                'Failed to load transactions',
                                style: textTheme.bodyMedium?.copyWith(
                                  color: Colors.grey[600],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Build welcome message
  Widget _buildWelcomeMessage(BuildContext context, String message) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          message,
          style: textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Here\'s your financial overview',
          style: textTheme.bodyMedium?.copyWith(
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }

  /// Build quick actions section
  Widget _buildQuickActions(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      children: [
        Expanded(
          child: _QuickActionButton(
            icon: Icons.payment,
            label: 'Pay',
            color: theme.colorScheme.primary,
            onTap: () {
              Navigator.pushNamed(context, AppRouter.payment);
            },
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _QuickActionButton(
            icon: Icons.request_quote,
            label: 'Request Loan',
            color: theme.colorScheme.secondary,
            onTap: () {
              Navigator.pushNamed(context, AppRouter.loanRequest);
            },
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _QuickActionButton(
            icon: Icons.history,
            label: 'History',
            color: Colors.grey.shade700,
            onTap: () {
              // TODO: Navigate to transaction history
            },
          ),
        ),
      ],
    );
  }

  /// Build My Funds card
  Widget _buildMyFundsCard(BuildContext context) {
    final theme = Theme.of(context);

    return InkWell(
      onTap: () {
        Navigator.pushNamed(context, AppRouter.fundList);
      },
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: theme.colorScheme.primary.withOpacity(0.1),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: theme.colorScheme.primary.withOpacity(0.3),
          ),
        ),
        child: Column(
          children: [
            Icon(
              Icons.account_balance_wallet,
              color: theme.colorScheme.primary,
              size: 28,
            ),
            const SizedBox(height: 8),
            Text(
              'My Funds',
              style: theme.textTheme.bodySmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: theme.colorScheme.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Build empty state for transactions
  Widget _buildEmptyState(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;

    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.grey.shade300,
        ),
      ),
      child: Column(
        children: [
          Icon(
            Icons.receipt_long_outlined,
            size: 64,
            color: Colors.grey.shade400,
          ),
          const SizedBox(height: 16),
          Text(
            'No transactions yet',
            style: textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: Colors.grey[700],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Your recent transactions will appear here',
            style: textTheme.bodyMedium?.copyWith(
              color: Colors.grey[600],
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

/// Quick Action Button Widget
class _QuickActionButton extends StatelessWidget {
  const _QuickActionButton({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: color.withOpacity(0.3),
          ),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: color,
              size: 28,
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: textTheme.bodySmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
