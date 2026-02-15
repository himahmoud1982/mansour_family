import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:mansour_family/core/theme/app_colors.dart';
import 'package:mansour_family/features/transactions/data/models/transaction_model.dart';
import 'package:mansour_family/features/transactions/presentation/providers/transaction_provider.dart';
import 'package:mansour_family/features/user/data/models/user_model.dart';
import 'package:mansour_family/features/user/presentation/providers/user_provider.dart';
import 'admin_transaction_detail_screen.dart';

/// Admin Transaction List Screen
/// Main dashboard for admins to view and manage pending/approved/rejected transactions
class AdminTransactionListScreen extends ConsumerStatefulWidget {
  const AdminTransactionListScreen({super.key});

  @override
  ConsumerState<AdminTransactionListScreen> createState() =>
      _AdminTransactionListScreenState();
}

class _AdminTransactionListScreenState
    extends ConsumerState<AdminTransactionListScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('admin.trans_title'.tr()),
        backgroundColor: AppColors.primaryOlive,
        foregroundColor: AppColors.white,
        elevation: 0,
        bottom: TabBar(
          controller: _tabController,

          indicatorColor: AppColors.primaryOlive.withValues(alpha: 0.1),
          labelColor: AppColors.secondaryGold,
          unselectedLabelColor: AppColors.white.withValues(alpha: 0.7),
          tabs: [
            Tab(
              icon: const Icon(Icons.pending_actions),
              text: 'admin.trans_pending'.tr(),
            ),
            Tab(
              icon: const Icon(Icons.check_circle_outline),
              text: 'admin.trans_approved'.tr(),
            ),
            Tab(
              icon: const Icon(Icons.cancel_outlined),
              text: 'admin.trans_rejected'.tr(),
            ),
          ],
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.backgroundLight, AppColors.primaryOliveLighter],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: TabBarView(
          controller: _tabController,
          children: [
            _buildTransactionList(TransactionStatus.pending),
            _buildTransactionList(TransactionStatus.approved),
            _buildTransactionList(TransactionStatus.rejected),
          ],
        ),
      ),
    );
  }

  Widget _buildTransactionList(TransactionStatus status) {
    final transactionsAsync = ref.watch(pendingTransactionsStreamProvider);

    return transactionsAsync.when(
      loading: () => Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(AppColors.primaryOlive),
            ),
            const SizedBox(height: 16),
            Text(
              'admin.trans_loading'.tr(),
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
      error: (error, stack) => Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.error_outline,
              size: 64,
              color: AppColors.error,
            ),
            const SizedBox(height: 16),
            Text(
              'admin.trans_error'.tr(),
              style: const TextStyle(
                color: AppColors.error,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
      data: (transactions) {
        final filteredTransactions = transactions
            .where((t) => t.status == status)
            .toList()
          ..sort((a, b) => b.createdAt.compareTo(a.createdAt));

        if (filteredTransactions.isEmpty) {
          return _buildEmptyState(status);
        }

        return RefreshIndicator(
          onRefresh: () async {
            ref.invalidate(pendingTransactionsStreamProvider);
          },
          color: AppColors.primaryOlive,
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: filteredTransactions.length,
            itemBuilder: (context, index) {
              final transaction = filteredTransactions[index];
              return _buildTransactionCard(transaction);
            },
          ),
        );
      },
    );
  }

  Widget _buildEmptyState(TransactionStatus status) {
    String message;
    IconData icon;

    switch (status) {
      case TransactionStatus.pending:
        message = 'admin.trans_no_pending'.tr();
        icon = Icons.inbox_outlined;
        break;
      case TransactionStatus.approved:
        message = 'admin.trans_no_approved'.tr();
        icon = Icons.check_circle_outline;
        break;
      case TransactionStatus.rejected:
        message = 'admin.trans_no_rejected'.tr();
        icon = Icons.cancel_outlined;
        break;
    }

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: 80,
            color: AppColors.grey,
          ),
          const SizedBox(height: 16),
          Text(
            message,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 16,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildTransactionCard(TransactionModel transaction) {
    return FutureBuilder<UserModel?>(
      future: _getUserData(transaction.performedBy),
      builder: (context, snapshot) {
        final user = snapshot.data;

        return InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => AdminTransactionDetailScreen(
                  transaction: transaction,
                  user: user,
                ),
              ),
            );
          },
          borderRadius: BorderRadius.circular(20),
          child: Container(
            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.white,
              boxShadow: [
                BoxShadow(
                  color: AppColors.primaryOlive.withValues(alpha: 0.1),
                  blurRadius: 20,
                  offset: const Offset(0, 4),
                ),
              ],
              border: transaction.status == TransactionStatus.pending
                  ? Border.all(
                      color: AppColors.pending.withValues(alpha: 0.3),
                      width: 2,
                    )
                  : null,
            ),
            child: Row(
              children: [
                // Transaction Type Icon
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    gradient: _getTransactionTypeGradient(transaction.type),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(
                    _getTransactionTypeIcon(transaction.type),
                    size: 28,
                    color: AppColors.white,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            user?.displayName ?? 'Unknown User',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          const SizedBox(width: 8),
                          _buildStatusBadge(transaction.status),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _getTransactionTypeLabel(transaction.type),
                        style: const TextStyle(
                          fontSize: 13,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Text(
                            _formatAmount(transaction.amount),
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: AppColors.primaryOlive,
                            ),
                          ),
                          const SizedBox(width: 16),
                          const Icon(
                            Icons.access_time,
                            size: 14,
                            color: AppColors.grey,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            _formatRelativeTime(transaction.createdAt),
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColors.grey,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const Icon(
                  Icons.arrow_forward_ios,
                  size: 16,
                  color: AppColors.grey,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildStatusBadge(TransactionStatus status) {
    Color backgroundColor;
    Color textColor;
    String label;

    switch (status) {
      case TransactionStatus.pending:
        backgroundColor = AppColors.pending.withValues(alpha: 0.15);
        textColor = AppColors.pending;
        label = 'admin.trans_pending'.tr();
        break;
      case TransactionStatus.approved:
        backgroundColor = AppColors.approved.withValues(alpha: 0.15);
        textColor = AppColors.approved;
        label = 'admin.trans_approved'.tr();
        break;
      case TransactionStatus.rejected:
        backgroundColor = AppColors.rejected.withValues(alpha: 0.15);
        textColor = AppColors.rejected;
        label = 'admin.trans_rejected'.tr();
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.bold,
          color: textColor,
        ),
      ),
    );
  }

  Future<UserModel?> _getUserData(String uid) async {
    final userRepository = ref.read(userRepositoryProvider);
    final result = await userRepository.getUserById(uid);
    return result.fold(
      (failure) => null,
      (user) => user,
    );
  }

  IconData _getTransactionTypeIcon(TransactionType type) {
    switch (type) {
      case TransactionType.deposit:
        return Icons.account_balance_wallet;
      case TransactionType.loanRequest:
        return Icons.request_quote;
      case TransactionType.loanRepayment:
        return Icons.payment;
      case TransactionType.monthlyFeeDeduction:
        return Icons.calendar_month;
      case TransactionType.sharedExpenseSplit:
        return Icons.receipt_long;
      case TransactionType.payout:
        return Icons.money_off;
    }
  }

  LinearGradient _getTransactionTypeGradient(TransactionType type) {
    switch (type) {
      case TransactionType.deposit:
        return const LinearGradient(
          colors: [AppColors.primaryOlive, AppColors.primaryOliveLight],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
      case TransactionType.loanRequest:
        return const LinearGradient(
          colors: [AppColors.secondaryGold, AppColors.secondaryGoldDark],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
      case TransactionType.loanRepayment:
        return const LinearGradient(
          colors: [AppColors.success, Color(0xFF43A047)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
      case TransactionType.monthlyFeeDeduction:
        return const LinearGradient(
          colors: [AppColors.info, Color(0xFF1976D2)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
      case TransactionType.sharedExpenseSplit:
        return const LinearGradient(
          colors: [AppColors.warning, Color(0xFFFB8C00)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
      case TransactionType.payout:
        return const LinearGradient(
          colors: [AppColors.error, Color(0xFFE53935)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
    }
  }

  String _getTransactionTypeLabel(TransactionType type) {
    switch (type) {
      case TransactionType.deposit:
        return 'admin.trans_type_deposit'.tr();
      case TransactionType.loanRequest:
        return 'admin.trans_type_loan_request'.tr();
      case TransactionType.loanRepayment:
        return 'admin.trans_type_loan_repayment'.tr();
      case TransactionType.monthlyFeeDeduction:
        return 'admin.trans_type_monthly_fee'.tr();
      case TransactionType.sharedExpenseSplit:
        return 'admin.trans_type_expense'.tr();
      case TransactionType.payout:
        return 'admin.trans_type_payout'.tr();
    }
  }

  String _formatAmount(double amount) {
    return '${amount.toStringAsFixed(2)} JOD';
  }

  String _formatRelativeTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inMinutes < 1) {
      return 'Just now';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    } else if (difference.inDays < 7) {
      return '${difference.inDays}d ago';
    } else {
      return '${dateTime.day}/${dateTime.month}/${dateTime.year}';
    }
  }
}
