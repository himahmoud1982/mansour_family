import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:mansour_family/core/theme/app_colors.dart';
import 'package:mansour_family/core/routes/app_router.dart';
import 'package:mansour_family/features/admin/presentation/screens/admin_user_approval_screen.dart';
import 'package:mansour_family/features/admin/presentation/screens/admin_transaction_list_screen.dart';
import 'package:mansour_family/features/auth/presentation/providers/auth_provider.dart';
import 'package:mansour_family/features/auth/presentation/screens/whitelist_management_screen.dart';

/// Admin Dashboard Screen
/// Main dashboard for admins with navigation to various admin functions
class AdminDashboardScreen extends ConsumerWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pendingUsersCountAsync = ref.watch(pendingUsersCountProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text('dashboard.admin'.tr()),
        backgroundColor: AppColors.primaryOlive,
        foregroundColor: AppColors.white,
        elevation: 0,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.backgroundLight, AppColors.primaryOliveLighter],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Welcome Section
                _buildWelcomeSection(context),
                const SizedBox(height: 24),

                // Pending Approvals Card (with Red Badge)
                _buildPendingApprovalsCard(
                  context,
                  ref,
                  pendingUsersCountAsync,
                ),
                const SizedBox(height: 16),

                // Whitelist Management Card
                _buildWhitelistCard(context),
                const SizedBox(height: 16),

                // Fund Management Card
                _buildFundManagementCard(context),
                const SizedBox(height: 16),

                // Other Admin Cards (placeholders for future features)
                _buildPlaceholderCard(
                  context: context,
                  icon: Icons.people_outline,
                  title: 'admin.user_management'.tr(),
                  subtitle: 'admin.user_management_subtitle'.tr(),
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('admin.user_management_soon'.tr()),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  },
                ),
                const SizedBox(height: 16),

                _buildDashboardCard(
                  context: context,
                  icon: Icons.receipt_long_outlined,
                  title: 'admin.financial_transactions'.tr(),
                  subtitle: 'admin.financial_transactions_subtitle'.tr(),
                  onTap: () {
                    Navigator.pushNamed(context, AppRouter.adminTransactionList);
                  },
                  showBadge: false,
                  badgeCount: 0,
                ),
                const SizedBox(height: 16),

                _buildPlaceholderCard(
                  context: context,
                  icon: Icons.settings_outlined,
                  title: 'admin.system_settings'.tr(),
                  subtitle: 'admin.system_settings_subtitle'.tr(),
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('admin.system_settings_soon'.tr()),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildWelcomeSection(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.primaryOlive, AppColors.primaryOliveDark],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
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
                child: const Icon(
                  Icons.admin_panel_settings,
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
                      'admin.welcome'.tr(),
                      style: TextStyle(
                        color: AppColors.white.withOpacity(0.8),
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'admin.subtitle'.tr(),
                      style: const TextStyle(
                        color: AppColors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            'admin.description'.tr(),
            style: TextStyle(
              color: AppColors.white.withOpacity(0.9),
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPendingApprovalsCard(
    BuildContext context,
    WidgetRef ref,
    AsyncValue<int> pendingUsersCountAsync,
  ) {
    return pendingUsersCountAsync.when(
      loading: () => _buildDashboardCard(
        context: context,
        icon: Icons.person_add_alt_1,
        title: 'admin.pending_requests'.tr(),
        subtitle: 'admin.pending_subtitle'.tr(),
        onTap: () {},
        showBadge: false,
        badgeCount: 0,
      ),
      error: (error, stack) => _buildDashboardCard(
        context: context,
        icon: Icons.person_add_alt_1,
        title: 'admin.pending_requests'.tr(),
        subtitle: 'admin.pending_error'.tr(),
        onTap: () {},
        showBadge: false,
        badgeCount: 0,
      ),
      data: (count) => _buildDashboardCard(
        context: context,
        icon: Icons.person_add_alt_1,
        title: 'admin.pending_requests'.tr(),
        subtitle: count == 0
            ? 'admin.no_pending'.tr()
            : 'admin.pending_count'.tr(args: [count.toString()]),
        onTap: () {
          Navigator.pushNamed(context, AppRouter.adminUserApproval);
        },
        showBadge: count > 0,
        badgeCount: count,
      ),
    );
  }

  Widget _buildWhitelistCard(BuildContext context) {
    return _buildDashboardCard(
      context: context,
      icon: Icons.phone_in_talk,
      title: 'auth.whitelist_management'.tr(),
      subtitle: 'إدارة الأرقام المسموح بها',
      onTap: () {
        Navigator.pushNamed(context, AppRouter.whitelistManagement);
      },
      showBadge: false,
      badgeCount: 0,
    );
  }

  Widget _buildFundManagementCard(BuildContext context) {
    return _buildDashboardCard(
      context: context,
      icon: Icons.account_balance_wallet,
      title: 'admin.fund_management'.tr(),
      subtitle: 'إدارة الصناديق المالية',
      onTap: () {
        Navigator.pushNamed(context, AppRouter.fundList);
      },
      showBadge: false,
      badgeCount: 0,
    );
  }

  Widget _buildPlaceholderCard({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return _buildDashboardCard(
      context: context,
      icon: icon,
      title: title,
      subtitle: subtitle,
      onTap: onTap,
      showBadge: false,
      badgeCount: 0,
    );
  }

  Widget _buildDashboardCard({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    required bool showBadge,
    required int badgeCount,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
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
        child: Row(
          children: [
            // Icon with optional badge
            Stack(
              children: [
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [AppColors.primaryOlive, AppColors.primaryOliveDark],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(
                    icon,
                    size: 28,
                    color: AppColors.white,
                  ),
                ),
                if (showBadge)
                  Positioned(
                    right: -4,
                    top: -4,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.error,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.error.withOpacity(0.4),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      constraints: const BoxConstraints(
                        minWidth: 24,
                        minHeight: 24,
                      ),
                      child: Text(
                        badgeCount > 99 ? '99+' : badgeCount.toString(),
                        style: const TextStyle(
                          color: AppColors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 13,
                      color: AppColors.grey,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: AppColors.grey,
            ),
          ],
        ),
      ),
    );
  }
}
