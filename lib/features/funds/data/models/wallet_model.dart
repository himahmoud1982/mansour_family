import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mansour_family/core/data/converters/timestamp_converter.dart';

part 'wallet_model.freezed.dart';
part 'wallet_model.g.dart';

/// Wallet status enum
enum WalletStatus {
  @JsonValue('active')
  active,
  @JsonValue('suspended')
  suspended,
  @JsonValue('exempt')
  exempt,
}

/// Loan schedule item model
@freezed
class LoanScheduleItemModel with _$LoanScheduleItemModel {
  const factory LoanScheduleItemModel({
    @TimestampConverter() required DateTime dueDate,
    required double amount,
    @Default(false) bool isPaid,
  }) = _LoanScheduleItemModel;

  factory LoanScheduleItemModel.fromJson(Map<String, dynamic> json) =>
      _$LoanScheduleItemModelFromJson(json);
}

/// Wallet statistics model
@freezed
class WalletStatsModel with _$WalletStatsModel {
  const factory WalletStatsModel({
    @Default(0.0) double totalPaid,
    @TimestampConverter() DateTime? lastPaymentDate,
  }) = _WalletStatsModel;

  factory WalletStatsModel.fromJson(Map<String, dynamic> json) =>
      _$WalletStatsModelFromJson(json);
}

/// Main Wallet model (User's wallet for a specific fund)
@freezed
class WalletModel with _$WalletModel {
  const factory WalletModel({
    required String fundId,
    @Default(0.0) double balance,
    @Default(0.0) double loanDebt,
    @Default(WalletStatus.active) WalletStatus status,
    @Default([]) List<LoanScheduleItemModel> loanSchedule,
    required WalletStatsModel stats,
  }) = _WalletModel;

  factory WalletModel.fromJson(Map<String, dynamic> json) =>
      _$WalletModelFromJson(json);
}
