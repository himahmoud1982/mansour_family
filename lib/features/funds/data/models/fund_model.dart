import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mansour_family/features/user/data/models/multilingual_name_model.dart';

part 'fund_model.freezed.dart';
part 'fund_model.g.dart';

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

  factory FundConfig.fromJson(Map<String, dynamic> json) =>
      _$FundConfigFromJson(json);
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

  factory FundManifest.fromJson(Map<String, dynamic> json) =>
      _$FundManifestFromJson(json);
}

/// Fund details model
@freezed
class FundDetailsModel with _$FundDetailsModel {
  const factory FundDetailsModel({
    required MultilingualNameModel name,
    required String description,
    @Default('💰') String icon,
  }) = _FundDetailsModel;

  factory FundDetailsModel.fromJson(Map<String, dynamic> json) =>
      _$FundDetailsModelFromJson(json);
}

/// Fund rules model
@freezed
class FundRulesModel with _$FundRulesModel {
  const factory FundRulesModel({
    required double monthlyFee,
    @Default(3) int penaltyMonthsLimit,
  }) = _FundRulesModel;

  factory FundRulesModel.fromJson(Map<String, dynamic> json) =>
      _$FundRulesModelFromJson(json);
}

/// Fund financials model
@freezed
class FundFinancialsModel with _$FundFinancialsModel {
  const factory FundFinancialsModel({
    @Default(0.0) double totalBalance,
    @Default(0.0) double totalDebt,
    double? goalAmount, // For charity funds
  }) = _FundFinancialsModel;

  factory FundFinancialsModel.fromJson(Map<String, dynamic> json) =>
      _$FundFinancialsModelFromJson(json);
}

/// Main Fund model
/// 
/// Refactored to use modular FundConfig instead of rigid FundType enum.
/// Each fund now has flexible configuration and manifest documentation.
@freezed
class FundModel with _$FundModel {
  const factory FundModel({
    required String fundId,
    required FundDetailsModel details,
    required FundConfig config,
    required FundRulesModel rules,
    required FundFinancialsModel financials,
    FundManifest? manifest,
  }) = _FundModel;

  factory FundModel.fromJson(Map<String, dynamic> json) =>
      _$FundModelFromJson(json);
}
