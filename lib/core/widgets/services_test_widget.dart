import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:mansour_family/injection_container.dart';
import 'package:mansour_family/core/theme/app_colors.dart';

/// Test Widget to verify localization and services integration
/// This widget demonstrates that all services are properly initialized
/// and localization is working correctly
class ServicesTestWidget extends ConsumerWidget {
  const ServicesTestWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Access services through dependency injection
    final notificationService = ref.notification;
    final syncService = ref.sync;
    final whatsappService = ref.whatsapp;
    final adManagerService = ref.adManager;

    return Scaffold(
      appBar: AppBar(
        title: Text('testing.services_initialized'.tr()),
        backgroundColor: AppColors.primaryOlive,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Localization Test Section
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'testing.localization_test'.tr(),
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'testing.welcome'.tr(),
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Current Locale: ${context.locale.toString()}',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.grey,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Text Direction: ${Directionality.of(context)}',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.grey,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Services Status Section
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Services Status',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 16),
                  _buildServiceStatus(
                    context,
                    'Notification Service',
                    notificationService != null,
                  ),
                  _buildServiceStatus(
                    context,
                    'Sync Service',
                    syncService != null,
                  ),
                  _buildServiceStatus(
                    context,
                    'WhatsApp Service',
                    whatsappService != null,
                  ),
                  _buildServiceStatus(
                    context,
                    'Ad Manager Service',
                    adManagerService != null,
                  ),
                  const SizedBox(height: 16),
                  _buildSyncStatus(context, syncService),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Test Actions Section
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Test Actions',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    onPressed: () async {
                      await notificationService.showInstantNotification(
                        id: 1,
                        title: 'testing.notification_test'.tr(),
                        body: 'testing.services_initialized'.tr(),
                      );
                    },
                    icon: const Icon(Icons.notifications),
                    label: const Text('Test Notification'),
                  ),
                  const SizedBox(height: 8),
                  ElevatedButton.icon(
                    onPressed: () {
                      // Switch language
                      final newLocale = context.locale.languageCode == 'ar'
                          ? const Locale('en', 'US')
                          : const Locale('ar', 'SA');
                      context.setLocale(newLocale);
                    },
                    icon: const Icon(Icons.language),
                    label: const Text('Switch Language'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildServiceStatus(
    BuildContext context,
    String serviceName,
    bool isInitialized,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(
            isInitialized ? Icons.check_circle : Icons.error,
            color: isInitialized ? AppColors.success : AppColors.error,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              serviceName,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
          Text(
            isInitialized ? 'Ready' : 'Not Ready',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: isInitialized ? AppColors.success : AppColors.error,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSyncStatus(BuildContext context, dynamic syncService) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.backgroundLight,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.greyLight),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Sync Status',
            style: Theme.of(context).textTheme.titleSmall,
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Icon(
                syncService?.isOnline == true
                    ? Icons.wifi
                    : Icons.wifi_off,
                color: syncService?.isOnline == true
                    ? AppColors.success
                    : AppColors.error,
              ),
              const SizedBox(width: 8),
              Text(
                syncService?.isOnline == true ? 'Online' : 'Offline',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            'Pending Operations: ${syncService?.pendingOperationsCount ?? 0}',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: AppColors.grey,
            ),
          ),
        ],
      ),
    );
  }
}
