// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TransactionModelImpl _$$TransactionModelImplFromJson(
        Map<String, dynamic> json) =>
    _$TransactionModelImpl(
      transactionId: json['transactionId'] as String,
      type: $enumDecode(_$TransactionTypeEnumMap, json['type']),
      amount: (json['amount'] as num).toDouble(),
      status: $enumDecode(_$TransactionStatusEnumMap, json['status']),
      proofImageUrl: json['proofImageUrl'] as String?,
      rejectionReason: json['rejectionReason'] as String?,
      relatedUsers: (json['relatedUsers'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      performedBy: json['performedBy'] as String,
      description: json['description'] as String?,
      fundId: json['fundId'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: const TimestampConverter().fromJson(json['updatedAt']),
    );

Map<String, dynamic> _$$TransactionModelImplToJson(
        _$TransactionModelImpl instance) =>
    <String, dynamic>{
      'transactionId': instance.transactionId,
      'type': _$TransactionTypeEnumMap[instance.type]!,
      'amount': instance.amount,
      'status': _$TransactionStatusEnumMap[instance.status]!,
      'proofImageUrl': instance.proofImageUrl,
      'rejectionReason': instance.rejectionReason,
      'relatedUsers': instance.relatedUsers,
      'performedBy': instance.performedBy,
      'description': instance.description,
      'fundId': instance.fundId,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': const TimestampConverter().toJson(instance.updatedAt),
    };

const _$TransactionTypeEnumMap = {
  TransactionType.deposit: 'deposit',
  TransactionType.monthlyFeeDeduction: 'monthly_fee_deduction',
  TransactionType.sharedExpenseSplit: 'shared_expense_split',
  TransactionType.payout: 'payout',
  TransactionType.loanRequest: 'loan_request',
  TransactionType.loanRepayment: 'loan_repayment',
};

const _$TransactionStatusEnumMap = {
  TransactionStatus.pending: 'pending',
  TransactionStatus.approved: 'approved',
  TransactionStatus.rejected: 'rejected',
};
