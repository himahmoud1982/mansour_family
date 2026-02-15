import 'package:flutter/material.dart';
import 'package:mansour_family/features/transactions/data/models/transaction_model.dart';

/// TransactionTile Widget
/// 
/// Displays a single transaction with appropriate icon, color, and status badge.
/// Supports RTL (Arabic) layout.
/// 
/// Logic:
/// - Icon: Arrow Up (Deposit), Arrow Down (Withdrawal/Fee), Handshake (Loan)
/// - Color: Green for incoming (+), Red for outgoing (-)
/// - Status Badge: Pending (Orange), Completed (Green), Rejected (Red)
class TransactionTile extends StatelessWidget {
  const TransactionTile({
    super.key,
    required this.transaction,
    this.onTap,
  });

  final TransactionModel transaction;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              // Transaction Icon
              _TransactionIcon(transaction: transaction),
              const SizedBox(width: 16),

              // Transaction Details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Transaction Type
                    Text(
                      _getTransactionTypeLabel(transaction.type),
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    // Date
                    Text(
                      _formatDate(transaction.createdAt),
                      style: textTheme.bodySmall?.copyWith(
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),

              // Amount and Status
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  // Amount
                  Text(
                    _getAmountLabel(transaction),
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: _getAmountColor(transaction),
                    ),
                  ),
                  const SizedBox(height: 4),
                  // Status Badge
                  _StatusBadge(status: transaction.status),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Get transaction type label
  String _getTransactionTypeLabel(TransactionType type) {
    switch (type) {
      case TransactionType.deposit:
        return 'Deposit';
      case TransactionType.monthlyFeeDeduction:
        return 'Monthly Fee';
      case TransactionType.sharedExpenseSplit:
        return 'Shared Expense';
      case TransactionType.payout:
        return 'Payout';
      case TransactionType.loanRequest:
        return 'Loan Request';
      case TransactionType.loanRepayment:
        return 'Loan Repayment';
    }
  }

  /// Get amount label with sign
  String _getAmountLabel(TransactionModel transaction) {
    final isPositive = _isPositiveTransaction(transaction);
    final sign = isPositive ? '+' : '-';
    return '$sign JOD ${transaction.amount.toStringAsFixed(2)}';
  }

  /// Get amount color based on transaction type
  Color _getAmountColor(TransactionModel transaction) {
    if (_isPositiveTransaction(transaction)) {
      return Colors.green.shade700;
    } else {
      return Colors.red.shade700;
    }
  }

  /// Check if transaction is positive (incoming)
  bool _isPositiveTransaction(TransactionModel transaction) {
    return transaction.type == TransactionType.deposit ||
        transaction.type == TransactionType.loanRequest;
  }

  /// Format date for display
  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inDays == 0) {
      return 'Today, ${_formatTime(date)}';
    } else if (difference.inDays == 1) {
      return 'Yesterday, ${_formatTime(date)}';
    } else if (difference.inDays < 7) {
      return '${difference.inDays} days ago';
    } else {
      return '${date.day}/${date.month}/${date.year}';
    }
  }

  /// Format time for display
  String _formatTime(DateTime date) {
    final hour = date.hour > 12 ? date.hour - 12 : date.hour;
    final minute = date.minute.toString().padLeft(2, '0');
    final period = date.hour >= 12 ? 'PM' : 'AM';
    return '$hour:$minute $period';
  }
}

/// Transaction Icon Widget
class _TransactionIcon extends StatelessWidget {
  const _TransactionIcon({required this.transaction});

  final TransactionModel transaction;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final iconData = _getIconData(transaction.type);
    final iconColor = _getIconColor(transaction);

    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        color: iconColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(
        iconData,
        color: iconColor,
        size: 24,
      ),
    );
  }

  /// Get icon based on transaction type
  IconData _getIconData(TransactionType type) {
    switch (type) {
      case TransactionType.deposit:
        return Icons.arrow_upward;
      case TransactionType.monthlyFeeDeduction:
        return Icons.arrow_downward;
      case TransactionType.sharedExpenseSplit:
        return Icons.arrow_downward;
      case TransactionType.payout:
        return Icons.arrow_downward;
      case TransactionType.loanRequest:
        return Icons.handshake;
      case TransactionType.loanRepayment:
        return Icons.arrow_downward;
    }
  }

  /// Get icon color based on transaction type
  Color _getIconColor(TransactionModel transaction) {
    if (transaction.type == TransactionType.deposit) {
      return Colors.green.shade700;
    } else if (transaction.type == TransactionType.loanRequest) {
      return Colors.blue.shade700;
    } else {
      return Colors.red.shade700;
    }
  }
}

/// Status Badge Widget
class _StatusBadge extends StatelessWidget {
  const _StatusBadge({required this.status});

  final TransactionStatus status;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;

    final (label, color) = _getStatusInfo(status);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color, width: 1),
      ),
      child: Text(
        label,
        style: textTheme.bodySmall?.copyWith(
          color: color,
          fontWeight: FontWeight.bold,
          fontSize: 10,
        ),
      ),
    );
  }

  /// Get status label and color
  (String, Color) _getStatusInfo(TransactionStatus status) {
    switch (status) {
      case TransactionStatus.pending:
        return ('Pending', Colors.orange.shade700);
      case TransactionStatus.approved:
        return ('Completed', Colors.green.shade700);
      case TransactionStatus.rejected:
        return ('Rejected', Colors.red.shade700);
    }
  }
}
