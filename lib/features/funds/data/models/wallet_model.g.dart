// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wallet_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LoanScheduleItemModelImpl _$$LoanScheduleItemModelImplFromJson(
        Map<String, dynamic> json) =>
    _$LoanScheduleItemModelImpl(
      dueDate: DateTime.parse(json['dueDate'] as String),
      amount: (json['amount'] as num).toDouble(),
      isPaid: json['isPaid'] as bool? ?? false,
    );

Map<String, dynamic> _$$LoanScheduleItemModelImplToJson(
        _$LoanScheduleItemModelImpl instance) =>
    <String, dynamic>{
      'dueDate': instance.dueDate.toIso8601String(),
      'amount': instance.amount,
      'isPaid': instance.isPaid,
    };

_$WalletStatsModelImpl _$$WalletStatsModelImplFromJson(
        Map<String, dynamic> json) =>
    _$WalletStatsModelImpl(
      totalPaid: (json['totalPaid'] as num?)?.toDouble() ?? 0.0,
      lastPaymentDate:
          const TimestampConverter().fromJson(json['lastPaymentDate']),
    );

Map<String, dynamic> _$$WalletStatsModelImplToJson(
        _$WalletStatsModelImpl instance) =>
    <String, dynamic>{
      'totalPaid': instance.totalPaid,
      'lastPaymentDate':
          const TimestampConverter().toJson(instance.lastPaymentDate),
    };

_$WalletModelImpl _$$WalletModelImplFromJson(Map<String, dynamic> json) =>
    _$WalletModelImpl(
      fundId: json['fundId'] as String,
      balance: (json['balance'] as num?)?.toDouble() ?? 0.0,
      loanDebt: (json['loanDebt'] as num?)?.toDouble() ?? 0.0,
      status: $enumDecodeNullable(_$WalletStatusEnumMap, json['status']) ??
          WalletStatus.active,
      loanSchedule: (json['loanSchedule'] as List<dynamic>?)
              ?.map((e) =>
                  LoanScheduleItemModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      stats: WalletStatsModel.fromJson(json['stats'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$WalletModelImplToJson(_$WalletModelImpl instance) =>
    <String, dynamic>{
      'fundId': instance.fundId,
      'balance': instance.balance,
      'loanDebt': instance.loanDebt,
      'status': _$WalletStatusEnumMap[instance.status]!,
      'loanSchedule': instance.loanSchedule,
      'stats': instance.stats,
    };

const _$WalletStatusEnumMap = {
  WalletStatus.active: 'active',
  WalletStatus.suspended: 'suspended',
  WalletStatus.exempt: 'exempt',
};
