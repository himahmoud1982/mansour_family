import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mansour_family/features/funds/data/models/fund_model.dart';
import 'package:mansour_family/features/funds/data/models/wallet_model.dart';
import 'package:mansour_family/features/funds/presentation/providers/fund_provider.dart';
import 'package:mansour_family/features/funds/presentation/providers/wallet_provider.dart';
import 'package:mansour_family/core/theme/app_theme.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

/// Fund Detail Screen
/// 
/// Displays comprehensive fund information with tabs for:
/// - About: FundManifest (Reason, Goals, Resolutions)
/// - Rules: Active FundConfig as badges
/// - My Wallet: User's specific wallet balance in this fund
class FundDetailScreen extends ConsumerStatefulWidget {
  final String fundId;

  const FundDetailScreen({
    super.key,
    required this.fundId,
  });

  @override
  ConsumerState<FundDetailScreen> createState() => _FundDetailScreenState();
}

class _FundDetailScreenState extends ConsumerState<FundDetailScreen>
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
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // App Bar with Fund Icon
          SliverAppBar(
            expandedHeight: 200.h,
            floating: false,
            pinned: true,
            backgroundColor: AppTheme.oliveGreen,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      AppTheme.oliveGreen,
                      AppTheme.oliveGreen.withOpacity(0.8),
                    ],
                  ),
                ),
                child: SafeArea(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Fund Icon
                      Consumer(
                        builder: (context, ref, child) {
                          final fundAsync = ref.watch(fundByIdProvider(widget.fundId));
                          return fundAsync.when(
                            data: (fund) {
                              final icon = fund?.details.icon ?? '💰';
                              return Container(
                                width: 80.w,
                                height: 80.h,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(20.r),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.2),
                                      blurRadius: 12,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: Center(
                                  child: Text(
                                    icon,
                                    style: TextStyle(fontSize: 40.sp),
                                  ),
                                ),
                              );
                            },
                            loading: () => Container(
                              width: 80.w,
                              height: 80.h,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(20.r),
                              ),
                              child: const Center(
                                child: CircularProgressIndicator(color: AppTheme.oliveGreen),
                              ),
                            ),
                            error: (_, __) => const SizedBox.shrink(),
                          );
                        },
                      ),
                      SizedBox(height: 16.h),
                      // Fund Name
                      Consumer(
                        builder: (context, ref, child) {
                          final fundAsync = ref.watch(fundByIdProvider(widget.fundId));
                          return fundAsync.when(
                            data: (fund) {
                              if (fund == null) {
                                return const SizedBox.shrink();
                              }
                              final name = Localizations.localeOf(context).languageCode == 'ar'
                                  ? fund.details.name.ar
                                  : fund.details.name.en;
                              return Text(
                                name,
                                style: theme.textTheme.headlineSmall?.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              );
                            },
                            loading: () => const CircularProgressIndicator(
                              color: AppTheme.gold,
                            ),
                            error: (_, __) => const SizedBox.shrink(),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
            bottom: TabBar(
              controller: _tabController,
              indicatorColor: AppTheme.gold,
              labelColor: AppTheme.gold,
              unselectedLabelColor: Colors.white70,
              tabs: [
                Tab(text: l10n.fund_about),
                Tab(text: l10n.fund_rules),
                Tab(text: l10n.fund_my_wallet),
              ],
            ),
          ),
          // Tab Content
          SliverFillRemaining(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildAboutTab(l10n, theme),
                _buildRulesTab(l10n, theme),
                _buildWalletTab(l10n, theme),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAboutTab(AppLocalizations l10n, ThemeData theme) {
    return Consumer(
      builder: (context, ref, child) {
        final fundAsync = ref.watch(fundByIdProvider(widget.fundId));

        return fundAsync.when(
          data: (fund) {
            if (fund == null) {
              return _buildEmptyState(l10n);
            }

            return SingleChildScrollView(
              padding: EdgeInsets.all(16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Description Card
                  _buildInfoCard(
                    l10n.fund_description,
                    fund.details.description,
                    Icons.description,
                    theme,
                  ),
                  SizedBox(height: 16.h),

                  // Creation Reason
                  if (fund.manifest != null) ...[
                    _buildInfoCard(
                      l10n.fund_creation_reason,
                      fund.manifest!.creationReason,
                      Icons.lightbulb_outline,
                      theme,
                    ),
                    SizedBox(height: 16.h),
                  ],

                  // Goals Section
                  if (fund.manifest != null && fund.manifest!.goals.isNotEmpty) ...[
                    _buildSectionHeader(
                      l10n.fund_goals,
                      Icons.flag,
                      theme,
                    ),
                    SizedBox(height: 12.h),
                    ...fund.manifest!.goals.map((goal) => _buildGoalItem(goal, theme)),
                    SizedBox(height: 16.h),
                  ],

                  // Resolutions Section
                  if (fund.manifest != null && fund.manifest!.resolutions.isNotEmpty) ...[
                    _buildSectionHeader(
                      l10n.fund_resolutions,
                      Icons.gavel,
                      theme,
                    ),
                    SizedBox(height: 12.h),
                    ...fund.manifest!.resolutions.map((resolution) => _buildResolutionItem(resolution, theme)),
                  ],
                ],
              ),
            );
          },
          loading: () => _buildLoadingState(),
          error: (_, __) => _buildErrorState(l10n),
        );
      },
    );
  }

  Widget _buildRulesTab(AppLocalizations l10n, ThemeData theme) {
    return Consumer(
      builder: (context, ref, child) {
        final fundAsync = ref.watch(fundByIdProvider(widget.fundId));

        return fundAsync.when(
          data: (fund) {
            if (fund == null) {
              return _buildEmptyState(l10n);
            }

            return SingleChildScrollView(
              padding: EdgeInsets.all(16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Fund Configuration Badges
                  _buildSectionHeader(
                    l10n.fund_configuration,
                    Icons.settings_suggest,
                    theme,
                  ),
                  SizedBox(height: 16.h),

                  // Can Lend
                  _buildRuleBadge(
                    l10n.fund_can_lend,
                    fund.config.canLend,
                    Icons.account_balance,
                    theme,
                  ),
                  SizedBox(height: 12.h),

                  // Has Mandatory Fee
                  _buildRuleBadge(
                    l10n.fund_has_mandatory_fee,
                    fund.config.hasMandatoryFee,
                    Icons.receipt_long,
                    theme,
                  ),
                  SizedBox(height: 12.h),

                  // Allow Donations
                  _buildRuleBadge(
                    l10n.fund_allow_donations,
                    fund.config.allowDonations,
                    Icons.volunteer_activism,
                    theme,
                  ),
                  SizedBox(height: 12.h),

                  // Requires Guarantor
                  _buildRuleBadge(
                    l10n.fund_requires_guarantor,
                    fund.config.requiresGuarantor,
                    Icons.handshake,
                    theme,
                  ),
                  SizedBox(height: 12.h),

                  // Distributes Profits
                  _buildRuleBadge(
                    l10n.fund_distributes_profits,
                    fund.config.distributesProfits,
                    Icons.trending_up,
                    theme,
                  ),
                  SizedBox(height: 24.h),

                  // Fund Rules Section
                  _buildSectionHeader(
                    l10n.fund_rules,
                    Icons.rule,
                    theme,
                  ),
                  SizedBox(height: 16.h),

                  // Monthly Fee
                  _buildRuleCard(
                    l10n.fund_monthly_fee,
                    '${fund.rules.monthlyFee.toStringAsFixed(2)} ${l10n.currency}',
                    Icons.attach_money,
                    theme,
                  ),
                  SizedBox(height: 12.h),

                  // Penalty Months Limit
                  _buildRuleCard(
                    l10n.fund_penalty_months_limit,
                    '${fund.rules.penaltyMonthsLimit} ${l10n.months}',
                    Icons.warning,
                    theme,
                  ),
                  SizedBox(height: 24.h),

                  // Loan Eligibility (if lending is enabled)
                  if (fund.config.canLend && fund.config.loanEligibilityMonths != null) ...[
                    _buildSectionHeader(
                      l10n.fund_loan_eligibility,
                      Icons.schedule,
                      theme,
                    ),
                    SizedBox(height: 16.h),
                    _buildRuleCard(
                      l10n.fund_loan_eligibility_months,
                      '${fund.config.loanEligibilityMonths} ${l10n.months}',
                      Icons.calendar_today,
                      theme,
                    ),
                  ],
                ],
              ),
            );
          },
          loading: () => _buildLoadingState(),
          error: (_, __) => _buildErrorState(l10n),
        );
      },
    );
  }

  Widget _buildWalletTab(AppLocalizations l10n, ThemeData theme) {
    return Consumer(
      builder: (context, ref, child) {
        final fundAsync = ref.watch(fundByIdProvider(widget.fundId));
        final walletAsync = ref.watch(userWalletProvider(widget.fundId));

        return fundAsync.when(
          data: (fund) {
            if (fund == null) {
              return _buildEmptyState(l10n);
            }

            return walletAsync.when(
              data: (wallet) {
                return SingleChildScrollView(
                  padding: EdgeInsets.all(16.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Wallet Balance Card
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.all(24.w),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              AppTheme.oliveGreen,
                              AppTheme.oliveGreen.withOpacity(0.8),
                            ],
                          ),
                          borderRadius: BorderRadius.circular(20.r),
                          boxShadow: [
                            BoxShadow(
                              color: AppTheme.oliveGreen.withOpacity(0.3),
                              blurRadius: 16,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.fund_my_wallet,
                              style: theme.textTheme.titleMedium?.copyWith(
                                color: Colors.white70,
                              ),
                            ),
                            SizedBox(height: 8.h),
                            Text(
                              '${wallet.balance.toStringAsFixed(2)} ${l10n.currency}',
                              style: theme.textTheme.headlineMedium?.copyWith(
                                color: AppTheme.gold,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 16.h),
                            Row(
                              children: [
                                Icon(
                                  wallet.status == 'active'
                                      ? Icons.check_circle
                                      : Icons.warning,
                                  color: wallet.status == 'active'
                                      ? Colors.green
                                      : Colors.orange,
                                  size: 20.sp,
                                ),
                                SizedBox(width: 8.w),
                                Text(
                                  wallet.status == 'active'
                                      ? l10n.wallet_status_active
                                      : l10n.wallet_status_suspended,
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 24.h),

                      // Wallet Details
                      _buildSectionHeader(
                        l10n.fund_wallet_details,
                        Icons.account_balance_wallet,
                        theme,
                      ),
                      SizedBox(height: 16.h),

                      // Total Contributions
                      _buildWalletDetailCard(
                        l10n.fund_total_contributions,
                        '${wallet.totalContributions.toStringAsFixed(2)} ${l10n.currency}',
                        Icons.trending_up,
                        Colors.green,
                        theme,
                      ),
                      SizedBox(height: 12.h),

                      // Total Withdrawals
                      _buildWalletDetailCard(
                        l10n.fund_total_withdrawals,
                        '${wallet.totalWithdrawals.toStringAsFixed(2)} ${l10n.currency}',
                        Icons.trending_down,
                        Colors.red,
                        theme,
                      ),
                      SizedBox(height: 12.h),

                      // Last Contribution Date
                      _buildWalletDetailCard(
                        l10n.fund_last_contribution,
                        wallet.lastContributionDate != null
                            ? _formatDate(wallet.lastContributionDate!)
                            : l10n.never,
                        Icons.calendar_today,
                        AppTheme.oliveGreen,
                        theme,
                      ),
                      SizedBox(height: 24.h),

                      // Fund Total Balance (if user has permission)
                      _buildSectionHeader(
                        l10n.fund_total_balance,
                        Icons.account_balance,
                        theme,
                      ),
                      SizedBox(height: 16.h),
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.all(20.w),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16.r),
                          border: Border.all(color: AppTheme.gold.withOpacity(0.3)),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              l10n.fund_total_balance,
                              style: theme.textTheme.titleMedium?.copyWith(
                                color: Colors.grey.shade700,
                              ),
                            ),
                            Text(
                              '${fund.financials.totalBalance.toStringAsFixed(2)} ${l10n.currency}',
                              style: theme.textTheme.titleLarge?.copyWith(
                                color: AppTheme.oliveGreen,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
              loading: () => _buildLoadingState(),
              error: (_, __) => _buildErrorState(l10n),
            );
          },
          loading: () => _buildLoadingState(),
          error: (_, __) => _buildErrorState(l10n),
        );
      },
    );
  }

  Widget _buildInfoCard(String title, String content, IconData icon, ThemeData theme) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(8.w),
                decoration: BoxDecoration(
                  color: AppTheme.oliveGreen.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Icon(icon, color: AppTheme.oliveGreen, size: 20.sp),
              ),
              SizedBox(width: 12.w),
              Text(
                title,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppTheme.oliveGreen,
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          Text(
            content,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: Colors.grey.shade700,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, IconData icon, ThemeData theme) {
    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(8.w),
          decoration: BoxDecoration(
            color: AppTheme.gold.withOpacity(0.2),
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Icon(icon, color: AppTheme.gold, size: 20.sp),
        ),
        SizedBox(width: 12.w),
        Text(
          title,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: AppTheme.oliveGreen,
          ),
        ),
      ],
    );
  }

  Widget _buildGoalItem(String goal, ThemeData theme) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(bottom: 8.h),
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppTheme.oliveGreen.withOpacity(0.2)),
      ),
      child: Row(
        children: [
          Container(
            width: 8.w,
            height: 8.h,
            decoration: BoxDecoration(
              color: AppTheme.gold,
              shape: BoxShape.circle,
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Text(
              goal,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: Colors.grey.shade800,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResolutionItem(String resolution, ThemeData theme) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(bottom: 8.h),
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppTheme.oliveGreen.withOpacity(0.2)),
      ),
      child: Row(
        children: [
          Icon(Icons.gavel, color: AppTheme.oliveGreen, size: 16.sp),
          SizedBox(width: 12.w),
          Expanded(
            child: Text(
              resolution,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: Colors.grey.shade800,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRuleBadge(String title, bool isActive, IconData icon, ThemeData theme) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: isActive ? AppTheme.gold.withOpacity(0.1) : Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: isActive ? AppTheme.gold : Colors.grey.shade300,
          width: 2,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(8.w),
            decoration: BoxDecoration(
              color: isActive ? AppTheme.gold : Colors.grey.shade300,
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Icon(
              icon,
              color: isActive ? Colors.white : Colors.grey.shade600,
              size: 20.sp,
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Text(
              title,
              style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: isActive ? AppTheme.oliveGreen : Colors.grey.shade600,
              ),
            ),
          ),
          Text(
            isActive ? '✅' : '❌',
            style: TextStyle(fontSize: 20.sp),
          ),
        ],
      ),
    );
  }

  Widget _buildRuleCard(String title, String value, IconData icon, ThemeData theme) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(8.w),
            decoration: BoxDecoration(
              color: AppTheme.oliveGreen.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Icon(icon, color: AppTheme.oliveGreen, size: 20.sp),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Text(
              title,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: Colors.grey.shade700,
              ),
            ),
          ),
          Text(
            value,
            style: theme.textTheme.titleMedium?.copyWith(
              color: AppTheme.oliveGreen,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWalletDetailCard(
    String title,
    String value,
    IconData icon,
    Color iconColor,
    ThemeData theme,
  ) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(8.w),
            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Icon(icon, color: iconColor, size: 20.sp),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Text(
              title,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: Colors.grey.shade700,
              ),
            ),
          ),
          Text(
            value,
            style: theme.textTheme.titleMedium?.copyWith(
              color: iconColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(AppLocalizations l10n) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.account_balance_wallet_outlined,
            size: 64.sp,
            color: Colors.grey.shade400,
          ),
          SizedBox(height: 16.h),
          Text(
            l10n.fund_not_found,
            style: TextStyle(
              fontSize: 16.sp,
              color: Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLoadingState() {
    return const Center(
      child: CircularProgressIndicator(color: AppTheme.gold),
    );
  }

  Widget _buildErrorState(AppLocalizations l10n) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.error_outline,
            size: 64.sp,
            color: Colors.red.shade400,
          ),
          SizedBox(height: 16.h),
          Text(
            l10n.error_loading_fund,
            style: TextStyle(
              fontSize: 16.sp,
              color: Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}
