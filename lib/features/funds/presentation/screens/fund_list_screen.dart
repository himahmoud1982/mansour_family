import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mansour_family/core/routes/app_router.dart';
import 'package:mansour_family/features/funds/data/models/fund_model.dart';
import 'package:mansour_family/features/funds/presentation/providers/fund_provider.dart';
import 'package:mansour_family/features/user/presentation/providers/user_provider.dart';
import 'package:mansour_family/core/theme/app_theme.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

/// Fund List Screen
/// 
/// Main entry point for browsing funds.
/// - Users can view all funds and tap to see details
/// - Admins see an Edit button on each card and a FAB to create new funds
class FundListScreen extends ConsumerWidget {
  const FundListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final isAdmin = ref.watch(isAdminProvider);
    final fundsAsync = ref.watch(allFundsProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.fund_list_title),
        backgroundColor: AppTheme.oliveGreen,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppTheme.oliveGreen.withOpacity(0.1),
              Colors.white,
            ],
          ),
        ),
        child: fundsAsync.when(
          data: (funds) {
            if (funds.isEmpty) {
              return _buildEmptyState(l10n, theme);
            }
            return _buildFundList(context, ref, funds, l10n, theme, isAdmin);
          },
          loading: () => _buildLoadingState(),
          error: (_, __) => _buildErrorState(l10n),
        ),
      ),
      floatingActionButton: isAdmin
          ? FloatingActionButton.extended(
              onPressed: () {
                Navigator.of(context).pushNamed(AppRouter.createFund);
              },
              backgroundColor: AppTheme.gold,
              icon: const Icon(Icons.add, color: Colors.white),
              label: Text(
                l10n.fund_create_new,
                style: const TextStyle(color: Colors.white),
              ),
            )
          : null,
    );
  }

  Widget _buildFundList(
    BuildContext context,
    WidgetRef ref,
    List<FundModel> funds,
    AppLocalizations l10n,
    ThemeData theme,
    bool isAdmin,
  ) {
    return RefreshIndicator(
      onRefresh: () async {
        ref.invalidate(allFundsProvider);
      },
      child: ListView.builder(
        padding: EdgeInsets.all(16.w),
        itemCount: funds.length,
        itemBuilder: (context, index) {
          final fund = funds[index];
          return _buildFundCard(context, ref, fund, l10n, theme, isAdmin);
        },
      ),
    );
  }

  Widget _buildFundCard(
    BuildContext context,
    WidgetRef ref,
    FundModel fund,
    AppLocalizations l10n,
    ThemeData theme,
    bool isAdmin,
  ) {
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    final fundName = isArabic ? fund.details.name.ar : fund.details.name.en;
    final creationReason = fund.manifest?.creationReason ?? '';

    return GestureDetector(
      onTap: () {
        Navigator.of(context).pushNamed(
          AppRouter.fundDetail,
          arguments: {'fundId': fund.fundId},
        );
      },
      child: Container(
        margin: EdgeInsets.only(bottom: 16.h),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Padding(
          padding: EdgeInsets.all(16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header: Icon + Name + Edit Button
              Row(
                children: [
                  // Fund Icon
                  Container(
                    width: 56.w,
                    height: 56.h,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          AppTheme.oliveGreen,
                          AppTheme.oliveGreen.withOpacity(0.8),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(16.r),
                      boxShadow: [
                        BoxShadow(
                          color: AppTheme.oliveGreen.withOpacity(0.3),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Center(
                      child: Text(
                        '💰',
                        style: TextStyle(fontSize: 28.sp),
                      ),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  // Fund Name
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          fundName,
                          style: theme.textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: AppTheme.oliveGreen,
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          fund.details.description,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: Colors.grey.shade600,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  // Edit Button (Admin Only)
                  if (isAdmin)
                    IconButton(
                      onPressed: () {
                        Navigator.of(context).pushNamed(
                          AppRouter.editFund,
                          arguments: {'fundId': fund.fundId},
                        );
                      },
                      icon: Icon(
                        Icons.edit,
                        color: AppTheme.gold,
                        size: 24.sp,
                      ),
                      tooltip: l10n.fund_edit,
                    ),
                ],
              ),
              SizedBox(height: 12.h),

              // Creation Reason
              if (creationReason.isNotEmpty) ...[
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                  decoration: BoxDecoration(
                    color: AppTheme.oliveGreen.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.lightbulb_outline,
                        color: AppTheme.oliveGreen,
                        size: 18.sp,
                      ),
                      SizedBox(width: 8.w),
                      Expanded(
                        child: Text(
                          creationReason,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: AppTheme.oliveGreen,
                            fontStyle: FontStyle.italic,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 12.h),
              ],

              // Feature Badges
              Wrap(
                spacing: 8.w,
                runSpacing: 8.h,
                children: [
                  if (fund.config.canLend)
                    _buildFeatureBadge(
                      Icons.account_balance,
                      l10n.fund_can_lend_short,
                      Colors.blue,
                      theme,
                    ),
                  if (fund.config.hasMandatoryFee)
                    _buildFeatureBadge(
                      Icons.receipt_long,
                      l10n.fund_has_fee_short,
                      Colors.orange,
                      theme,
                    ),
                  if (fund.config.allowDonations)
                    _buildFeatureBadge(
                      Icons.volunteer_activism,
                      l10n.fund_donations_short,
                      Colors.green,
                      theme,
                    ),
                  if (fund.config.requiresGuarantor)
                    _buildFeatureBadge(
                      Icons.handshake,
                      l10n.fund_guarantor_short,
                      Colors.purple,
                      theme,
                    ),
                  if (fund.config.distributesProfits)
                    _buildFeatureBadge(
                      Icons.trending_up,
                      l10n.fund_profits_short,
                      Colors.amber,
                      theme,
                    ),
                ],
              ),

              // Fund Balance (Bottom)
              SizedBox(height: 12.h),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                decoration: BoxDecoration(
                  color: Colors.grey.shade50,
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.account_balance_wallet,
                          color: AppTheme.oliveGreen,
                          size: 18.sp,
                        ),
                        SizedBox(width: 8.w),
                        Text(
                          l10n.fund_total_balance,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: Colors.grey.shade700,
                          ),
                        ),
                      ],
                    ),
                    Text(
                      '${fund.financials.totalBalance.toStringAsFixed(2)} ${l10n.currency}',
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: AppTheme.oliveGreen,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFeatureBadge(
    IconData icon,
    String label,
    Color color,
    ThemeData theme,
  ) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 14.sp),
          SizedBox(width: 4.w),
          Text(
            label,
            style: theme.textTheme.bodySmall?.copyWith(
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLoadingState() {
    return ListView.builder(
      padding: EdgeInsets.all(16.w),
      itemCount: 5,
      itemBuilder: (context, index) {
        return Container(
          margin: EdgeInsets.only(bottom: 16.h),
          height: 180.h,
          decoration: BoxDecoration(
            color: Colors.grey.shade200,
            borderRadius: BorderRadius.circular(20.r),
          ),
        );
      },
    );
  }

  Widget _buildEmptyState(AppLocalizations l10n, ThemeData theme) {
    return Center(
      child: SingleChildScrollView(
        padding: EdgeInsets.all(32.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 120.w,
              height: 120.h,
              decoration: BoxDecoration(
                color: AppTheme.oliveGreen.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Icon(
                  Icons.account_balance_wallet_outlined,
                  size: 60.sp,
                  color: AppTheme.oliveGreen,
                ),
              ),
            ),
            SizedBox(height: 24.h),
            Text(
              l10n.fund_no_funds,
              style: theme.textTheme.headlineSmall?.copyWith(
                color: AppTheme.oliveGreen,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 12.h),
            Text(
              l10n.fund_no_funds_description,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: Colors.grey.shade600,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildErrorState(AppLocalizations l10n) {
    return Center(
      child: SingleChildScrollView(
        padding: EdgeInsets.all(32.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: 64.sp,
              color: Colors.red,
            ),
            SizedBox(height: 16.h),
            Text(
              l10n.fund_error_loading,
              style: TextStyle(
                fontSize: 18.sp,
                color: Colors.grey.shade700,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  