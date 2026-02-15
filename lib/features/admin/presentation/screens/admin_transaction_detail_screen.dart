import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:mansour_family/core/theme/app_colors.dart';
import 'package:mansour_family/features/transactions/data/models/transaction_model.dart';
import 'package:mansour_family/features/transactions/presentation/providers/transaction_provider.dart';
import 'package:mansour_family/features/user/data/models/user_model.dart';
import 'package:mansour_family/features/auth/presentation/providers/auth_provider.dart';
import 'package:mansour_family/features/funds/data/models/fund_model.dart';
import 'package:mansour_family/features/funds/presentation/providers/fund_provider.dart';
import '../widgets/transaction_action_dialog.dart';

/// Admin Transaction Detail Screen
/// Detailed view of a transaction with proof viewer and approve/reject actions
class AdminTransactionDetailScreen extends ConsumerStatefulWidget {
  final TransactionModel transaction;
  final UserModel? user;

  const AdminTransactionDetailScreen({
    super.key,
    required this.transaction,
    this.user,
  });

  @override
  ConsumerState<AdminTransactionDetailScreen> createState() =>
      _AdminTransactionDetailScreenState();
}

class _AdminTransactionDetailScreenState
    extends ConsumerState<AdminTransactionDetailScreen> {
  bool _isProcessing = false;

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authNotifierProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text('admin.trans_detail_title'.tr()),
        backgroundColor: AppColors.primaryOlive,
        foregroundColor: AppColors.white,
        elevation: 0,
      ),
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [AppColors.backgroundLight, AppColors.primaryOliveLighter],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTransactionHeader(),
                  const SizedBox(height: 24),
                  _buildTransactionDetails(),
                  const SizedBox(height: 24),
                  if (widget.transaction.proofImageUrl != null)
                    _buildProofSection(),
                  const SizedBox(height: 24),
                  if (widget.transaction.rejectionReason != null)
                    _buildRejectionReasonSection(),
                  const SizedBox(height: 100), // Space for action bar
                ],
              ),
            ),
          ),
          if (_isProcessing)
            Container(
              color: AppColors.black.withOpacity(0.5),
              child: Center(
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CircularProgressIndicator(
                          valueColor: AlwaysStoppedAnimation<Color>(
                            AppColors.primaryOlive,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'loading'.tr(),
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
      bottomNavigationBar: widget.transaction.status == TransactionStatus.pending
          ? _buildActionBar(authState)
          : null,
    );
  }

  Widget _buildTransactionHeader() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: _getTransactionTypeGradient(widget.transaction.type),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryOlive.withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: AppColors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(
                  _getTransactionTypeIcon(widget.transaction.type),
                  size: 32,
                  color: AppColors.white,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _getTransactionTypeLabel(widget.transaction.type),
                      style: const TextStyle(
                        color: AppColors.white,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _formatAmount(widget.transaction.amount),
                      style: const TextStyle(
                        color: AppColors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              _buildStatusBadge(widget.transaction.status),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTransactionDetails() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryOlive.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Transaction Details',
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 16),
          _buildDetailRow(
            icon: Icons.person,
            label: 'admin.trans_user'.tr(),
            value: widget.user?.basicInfo.fullName.en ?? 'Unknown User',
          ),
          const SizedBox(height: 12),
          _buildDetailRow(
            icon: Icons.phone,
            label: 'Phone',
            value: widget.user?.basicInfo.phone ?? 'N/A',
          ),
          const SizedBox(height: 12),
          _buildDetailRow(
            icon: Icons.calendar_today,
            label: 'admin.trans_date'.tr(),
            value: _formatDateTime(widget.transaction.createdAt),
          ),
          const SizedBox(height: 12),
          _buildDetailRow(
            icon: Icons.info_outline,
            label: 'admin.trans_status'.tr(),
            value: _getStatusLabel(widget.transaction.status),
          ),
          if (widget.transaction.fundId != null) ...[
            const SizedBox(height: 12),
            _buildFundDetailRow(),
          ],
          if (widget.transaction.description != null &&
              widget.transaction.description!.isNotEmpty) ...[
            const SizedBox(height: 12),
            _buildDetailRow(
              icon: Icons.description,
              label: 'admin.trans_description'.tr(),
              value: widget.transaction.description!,
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildFundDetailRow() {
    return FutureBuilder<FundModel?>(
      future: _getFundData(widget.transaction.fundId!),
      builder: (context, snapshot) {
        final fund = snapshot.data;
        return _buildDetailRow(
          icon: Icons.account_balance,
          label: 'admin.trans_fund'.tr(),
          value: fund?.details.name.en ?? 'Unknown Fund',
        );
      },
    );
  }

  Widget _buildProofSection() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryOlive.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.receipt_long,
                color: AppColors.primaryOlive,
              ),
              const SizedBox(width: 8),
              Text(
                'admin.trans_proof'.tr(),
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          InkWell(
            onTap: () => _showProofViewer(),
            borderRadius: BorderRadius.circular(16),
            child: Container(
              height: 200,
              decoration: BoxDecoration(
                color: AppColors.greyLight,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: AppColors.primaryOlive.withOpacity(0.3),
                  width: 2,
                ),
              ),
              child: Stack(
                children: [
                  Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.image,
                          size: 64,
                          color: AppColors.grey,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'admin.view_proof'.tr(),
                          style: TextStyle(
                            color: AppColors.primaryOlive,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: AppColors.primaryOlive,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(
                        Icons.fullscreen,
                        color: AppColors.white,
                        size: 20,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRejectionReasonSection() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.rejected.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.rejected.withOpacity(0.3),
          width: 2,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.cancel,
                color: AppColors.rejected,
              ),
              const SizedBox(width: 8),
              Text(
                'admin.trans_rejection_reason'.tr(),
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.rejected,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            widget.transaction.rejectionReason ?? '',
            style: TextStyle(
              fontSize: 14,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionBar(AuthState authState) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: _isProcessing ? null : _handleReject,
                icon: const Icon(Icons.cancel),
                label: Text('admin.reject_btn'.tr()),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.rejected,
                  side: const BorderSide(color: AppColors.rejected, width: 2),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: ElevatedButton.icon(
                onPressed: _isProcessing ? null : _handleApprove,
                icon: const Icon(Icons.check_circle),
                label: Text('admin.approve_btn'.tr()),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryOlive,
                  foregroundColor: AppColors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          icon,
          size: 20,
          color: AppColors.primaryOlive,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStatusBadge(TransactionStatus status) {
    Color backgroundColor;
    Color textColor;
    String label;

    switch (status) {
      case TransactionStatus.pending:
        backgroundColor = AppColors.pending.withOpacity(0.2);
        textColor = AppColors.white;
        label = 'admin.trans_pending'.tr();
        break;
      case TransactionStatus.approved:
        backgroundColor = AppColors.approved.withOpacity(0.2);
        textColor = AppColors.white;
        label = 'admin.trans_approved'.tr();
        break;
      case TransactionStatus.rejected:
        backgroundColor = AppColors.rejected.withOpacity(0.2);
        textColor = AppColors.white;
        label = 'admin.trans_rejected'.tr();
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: textColor,
        ),
      ),
    );
  }

  void _showProofViewer() {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        child: Stack(
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                AppBar(
                  title: Text('admin.trans_proof'.tr()),
                  backgroundColor: AppColors.primaryOlive,
                  foregroundColor: AppColors.white,
                  automaticallyImplyLeading: false,
                  actions: [
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.network(
                      widget.transaction.proofImageUrl!,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          height: 300,
                          color: AppColors.greyLight,
                          child: Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.broken_image,
                                  size: 64,
                                  color: AppColors.grey,
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'Failed to load image',
                                  style: TextStyle(
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;
                        return Container(
                          height: 300,
                          color: AppColors.greyLight,
                          child: Center(
                            child: CircularProgressIndicator(
                              value: loadingProgress.expectedTotalBytes != null
                                  ? loadingProgress.cumulativeBytesLoaded /
                                      loadingProgress.expectedTotalBytes!
                                  : null,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                AppColors.primaryOlive,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _handleApprove() async {
    final authState = ref.read(authNotifierProvider);
    final adminId = authState.user?.uid;

    if (adminId == null) {
      _showErrorSnackBar('Unauthorized access');
      return;
    }

    final confirmed = await _showConfirmDialog(
      title: 'admin.approve_confirm_title'.tr(),
      message: 'admin.approve_confirm_msg'.tr(),
    );

    if (!confirmed) return;

    setState(() => _isProcessing = true);

    final success = await ref.read(transactionNotifierProvider.notifier).approveTransaction(
      transactionId: widget.transaction.transactionId,
      adminId: adminId,
    );

    setState(() => _isProcessing = false);

    if (success && mounted) {
      _showSuccessSnackBar('admin.trans_approved_success'.tr());
      Navigator.pop(context);
    } else if (mounted) {
      _showErrorSnackBar('Failed to approve transaction');
    }
  }

  Future<void> _handleReject() async {
    final reason = await showDialog<String>(
      context: context,
      builder: (context) => TransactionActionDialog(),
    );

    if (reason == null || reason.isEmpty) return;

    final authState = ref.read(authNotifierProvider);
    final adminId = authState.user?.uid;

    if (adminId == null) {
      _showErrorSnackBar('Unauthorized access');
      return;
    }

    final confirmed = await _showConfirmDialog(
      title: 'admin.reject_confirm_title'.tr(),
      message: 'admin.reject_confirm_msg'.tr(),
    );

    if (!confirmed) return;

    setState(() => _isProcessing = true);

    final success = await ref.read(transactionNotifierProvider.notifier).rejectTransaction(
      transactionId: widget.transaction.transactionId,
      adminId: adminId,
      reason: reason,
    );

    setState(() => _isProcessing = false);

    if (success && mounted) {
      _showSuccessSnackBar('admin.trans_rejected_success'.tr());
      Navigator.pop(context);
    } else if (mounted) {
      _showErrorSnackBar('Failed to reject transaction');
    }
  }

  Future<bool> _showConfirmDialog({
    required String title,
    required String message,
  }) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text('admin.cancel'.tr()),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryOlive,
            ),
            child: Text('admin.approve_confirm'.tr()),
          ),
        ],
      ),
    );
    return result ?? false;
  }

  void _showSuccessSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppColors.success,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppColors.error,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  Future<FundModel?> _getFundData(String fundId) async {
    final fundRepository = ref.read(fundRepositoryProvider);
    final result = await fundRepository.getFundById(fundId);
    return result.fold(
      (failure) => null,
      (fund) => fund,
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

  String _getStatusLabel(TransactionStatus status) {
    switch (status) {
      case TransactionStatus.pending:
        return 'admin.trans_pending'.tr();
      case TransactionStatus.approved:
        return 'admin.trans_approved'.tr();
      case TransactionStatus.rejected:
        return 'admin.trans_rejected'.tr();
    }
  }

  String _formatAmount(double amount) {
    return '${amount.toStringAsFixed(2)} JOD';
  }

  String _formatDateTime(DateTime dateTime) {
    return '${dateTime.day}/${dateTime.month}/${dateTime.year} at ${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}';
  }
}
