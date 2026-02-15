import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mansour_family/features/user/data/models/multilingual_name_model.dart';

part 'fund.freezed.dart';

/// Fund configuration - modular settings for fund behavior
/// 
/// This replaces the rigid FundType enum with flexible, composable settings.
/// Each fund can have any combination of these capabilities.
@freezed
class FundConfig with _$FundConfig {
  const factory FundConfig({
    /// Whether this fund allows lending to members
    @Default(false) bool canLend,
    
    /// Whether this fund has mandatory monthly fees
    @Default(false) bool hasMandatoryFee,
    
    /// Whether this fund accepts donations
    @Default(true) bool allowDonations,
    
    /// Whether loans from this fund require a guarantor
    @Default(false) bool requiresGuarantor,
    
    /// Whether this fund distributes profits to members
    @Default(false) bool distributesProfits,
    
    /// Number of consecutive months of contributions required for loan eligibility
    /// null means loans are not available regardless of canLend setting
    int? loanEligibilityMonths,
  }) = _FundConfig;
}

/// Fund manifest - documentation and purpose tracking
/// 
/// Captures the intent, goals, and resolutions associated with a fund.
/// This provides transparency and historical context for fund decisions.
@freezed
class FundManifest with _$FundManifest {
  const factory FundManifest({
    /// The reason why this fund was created
    required String creationReason,
    
    /// List of goals this fund aims to achieve
    @Default([]) List<String> goals,
    
    /// List of resolutions or decisions made about this fund
    @Default([]) List<String> resolutions,
  }) = _FundManifest;
}

/// Fund details entity
@freezed
class FundDetails with _$FundDetails {
  const factory FundDetails({
    required MultilingualNameModel name,
    required String description,
  }) = _FundDetails;
}

/// Fund rules entity
@freezed
class FundRules with _$FundRules {
  const factory FundRules({
    required double monthlyFee,
    @Default(3) int penaltyMonthsLimit,
  }) = _FundRules;
}

/// Fund financials entity
@freezed
class FundFinancials with _$FundFinancials {
  const factory FundFinancials({
    @Default(0.0) double totalBalance,
    @Default(0.0) double totalDebt,
    double? goalAmount,
  }) = _FundFinancials;
}

/// Main Fund entity
/// 
/// Domain entity representing a fund in the system.
/// Uses modular FundConfig instead of rigid FundType enum.
@freezed
class Fund with _$Fund {
  const factory Fund({
    required String fundId,
    required FundDetails details,
    required FundConfig config,
    required FundRules rules,
    required FundFinancials financials,
    FundManifest? manifest,
  }) = _Fund;
}
