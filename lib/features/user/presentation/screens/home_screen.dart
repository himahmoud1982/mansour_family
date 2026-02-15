import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:mansour_family/core/theme/app_colors.dart';
import 'package:mansour_family/features/user/presentation/providers/user_provider.dart';
import 'package:mansour_family/features/auth/presentation/providers/auth_provider.dart';
import 'package:mansour_family/features/auth/presentation/screens/whitelist_management_screen.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentUserData = ref.watch(currentUserDataProvider);
    final isAdmin = ref.watch(isAdminProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text('dashboard.title'.tr()),
        actions: [
          // Language switcher
          IconButton(
            icon: const Icon(Icons.language),
            onPressed: () {
              if (context.locale.languageCode == 'ar') {
                context.setLocale(const Locale('en', 'US'));
              } else {
                context.setLocale(const Locale('ar', 'SA'));
              }
            },
          ),
          // Logout
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              final authNotifier = ref.read(authNotifierProvider.notifier);
              await authNotifier.logout();
            },
          ),
        ],
      ),
      body: currentUserData.when(
        data: (user) {
          if (user == null) {
            return Center(
              child: Text('dashboard.no_user_data'.tr()),
            );
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Welcome card
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 30,
                          backgroundColor: AppColors.primaryOlive,
                          backgroundImage: user.basicInfo.avatarUrl != null
                              ? NetworkImage(user.basicInfo.avatarUrl!)
                              : null,
                          child: user.basicInfo.avatarUrl == null
                              ? const Icon(Icons.person, color: AppColors.white)
                              : null,
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                context.locale.languageCode == 'ar'
                                    ? user.basicInfo.fullName.ar
                                    : user.basicInfo.fullName.en,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                user.basicInfo.phone,
                                style: const TextStyle(
                                  color: AppColors.grey,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // Main menu grid
                GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: 2,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  children: [
                    _buildMenuCard(
                      context,
                      icon: Icons.account_balance_wallet,
                      title: 'dashboard.funds'.tr(),
                      color: AppColors.primaryOlive,
                      onTap: () {
                        // TODO: Navigate to funds screen
                      },
                    ),
                    _buildMenuCard(
                      context,
                      icon: Icons.receipt_long,
                      title: 'dashboard.transactions'.tr(),
                      color: AppColors.secondaryGold,
                      onTap: () {
                        // TODO: Navigate to transactions screen
                      },
                    ),
                    _buildMenuCard(
                      context,
                      icon: Icons.bloodtype,
                      title: 'dashboard.blood_bank'.tr(),
                      color: AppColors.bloodRed,
                      onTap: () {
                        // TODO: Navigate to blood bank screen
                      },
                    ),
                    _buildMenuCard(
                      context,
                      icon: Icons.people,
                      title: 'dashboard.community'.tr(),
                      color: AppColors.primaryOlive,
                      onTap: () {
                        // TODO: Navigate to community screen
                      },
                    ),
                    _buildMenuCard(
                      context,
                      icon: Icons.account_tree,
                      title: 'dashboard.family_tree'.tr(),
                      color: AppColors.secondaryGold,
                      onTap: () {
                        // TODO: Navigate to family tree screen
                      },
                    ),
                    _buildMenuCard(
                      context,
                      icon: Icons.business_center,
                      title: 'dashboard.directory'.tr(),
                      color: AppColors.primaryOlive,
                      onTap: () {
                        // TODO: Navigate to directory screen
                      },
                    ),
                    if (isAdmin)
                      _buildMenuCard(
                        context,
                        icon: Icons.admin_panel_settings,
                        title: 'dashboard.admin'.tr(),
                        color: AppColors.error,
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => const WhitelistManagementScreen(),
                            ),
                          );
                        },
                      ),
                  ],
                ),
              ],
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(
          child: Text('dashboard.error'.tr()),
        ),
      ),
    );
  }

  Widget _buildMenuCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 48,
                color: color,
              ),
              const SizedBox(height: 12),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
