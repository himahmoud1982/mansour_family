import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mansour_family/core/data/converters/timestamp_converter.dart';

part 'transaction_model.freezed.dart';
part 'transaction_model.g.dart';

/// Transaction type enum
enum TransactionType {
  @JsonValue('deposit')
  deposit,
  @JsonValue('monthly_fee_deduction')
  monthlyFeeDeduction,
  @JsonValue('shared_expense_split')
  sharedExpenseSplit,
  @JsonValue('payout')
  payout,
  @JsonValue('loan_request')
  loanRequest,
  @JsonValue('loan_repayment')
  loanRepayment,
}

/// Transaction status enum
enum TransactionStatus {
  @JsonValue('pending')
  pending,
  @JsonValue('approved')
  approved,
  @JsonValue('rejected')
  rejected,
}

/// Main Transaction model
@freezed
class TransactionModel with _$TransactionModel {
  const factory TransactionModel({
    required String transactionId,
    required TransactionType type,
    required double amount,
    required TransactionStatus status,
    String? proofImageUrl, // Firebase Storage URL for receipt
    String? rejectionReason,
    required List<String> relatedUsers, // UIDs affected by this transaction
    required String performedBy, // Admin UID or User UID who performed the action
    String? description,
    String? fundId, // Related fund (if applicable)
    @TimestampConverter() required DateTime createdAt,
    @TimestampConverter() DateTime? updatedAt,
  }) = _TransactionModel;

  factory TransactionModel.fromJson(Map<String, dynamic> json) =>
      _$TransactionModelFromJson(json);
}
