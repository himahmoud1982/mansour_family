import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mansour_family/services/i_ad_manager_service.dart';
import 'package:mansour_family/services/ad_manager_service.dart';
import 'package:mansour_family/services/i_sync_service.dart';
import 'package:mansour_family/services/sync_service.dart';
import 'package:mansour_family/services/i_whatsapp_service.dart';
import 'package:mansour_family/services/whatsapp_service.dart';
import 'package:mansour_family/services/i_notification_service.dart';
import 'package:mansour_family/services/notification_service.dart';

/// Dependency Injection Container
/// Registers all services as Riverpod providers for clean architecture
/// 
/// Usage:
/// ```dart
/// final adManager = ref.watch(adManagerServiceProvider);
/// final notificationService = ref.watch(notificationServiceProvider);
/// ```
class InjectionContainer {
  // Private constructor to prevent instantiation
  InjectionContainer._();

  // ============================================
  // Ad Manager Service Providers
  // ============================================

  /// Ad Manager Service Provider (Lazy Singleton)
  /// Handles all AdMob-related operations
  static final adManagerServiceProvider = Provider<IAdManagerService>((ref) {
    final service = AdManagerService();
    
    // Dispose when provider is no longer needed
    ref.onDispose(() {
      service.dispose();
    });
    
    return service;
  });

  // ============================================
  // Sync Service Providers
  // ============================================

  /// Sync Service Provider (Lazy Singleton)
  /// Handles offline/online data synchronization
  static final syncServiceProvider = Provider<ISyncService>((ref) {
    final service = SyncService();
    
    // Initialize service on first access
    service.initialize();
    
    // Dispose when provider is no longer needed
    ref.onDispose(() {
      service.dispose();
    });
    
    return service;
  });

  // ============================================
  // WhatsApp Service Providers
  // ============================================

  /// WhatsApp Service Provider (Lazy Singleton)
  /// Handles WhatsApp communication
  static final whatsappServiceProvider = Provider<IWhatsAppService>((ref) {
    return WhatsAppService();
  });

  // ============================================
  // Notification Service Providers
  // ============================================

  /// Notification Service Provider (Lazy Singleton)
  /// Handles local notifications
  static final notificationServiceProvider = Provider<INotificationService>((ref) {
    final service = NotificationService();
    
    // Initialize service on first access
    service.initialize();
    
    return service;
  });

  // ============================================
  // Convenience Accessors
  // ============================================

  /// Get all services as a map
  static Map<String, dynamic> getAllServices(ProviderRef ref) {
    return {
      'adManager': ref.watch(adManagerServiceProvider),
      'sync': ref.watch(syncServiceProvider),
      'whatsapp': ref.watch(whatsappServiceProvider),
      'notification': ref.watch(notificationServiceProvider),
    };
  }

  /// Initialize all services
  /// Call this in main.dart after Firebase initialization
  static Future<void> initializeServices(ProviderContainer container) async {
    // Services are lazy-loaded, so they'll initialize on first access
    // If you need to initialize all services upfront, uncomment below:
    
    // container.read(adManagerServiceProvider);
    // container.read(syncServiceProvider);
    // container.read(whatsappServiceProvider);
    // container.read(notificationServiceProvider);
    
    print('InjectionContainer: Services ready for lazy initialization');
  }
}

// ============================================
// Extension for easy access to providers
// ============================================

extension InjectionContainerRef on ProviderRef {
  /// Access Ad Manager Service
  IAdManagerService get adManager => read(InjectionContainer.adManagerServiceProvider);

  /// Access Sync Service
  ISyncService get sync => read(InjectionContainer.syncServiceProvider);

  /// Access WhatsApp Service
  IWhatsAppService get whatsapp => read(InjectionContainer.whatsappServiceProvider);

  /// Access Notification Service
  INotificationService get notification => read(InjectionContainer.notificationServiceProvider);
}

extension InjectionContainerWidgetRef on WidgetRef {
  /// Access Ad Manager Service
  IAdManagerService get adManager => watch(InjectionContainer.adManagerServiceProvider);

  /// Access Sync Service
  ISyncService get sync => watch(InjectionContainer.syncServiceProvider);

  /// Access WhatsApp Service
  IWhatsAppService get whatsapp => watch(InjectionContainer.whatsappServiceProvider);

  /// Access Notification Service
  INotificationService get notification => watch(InjectionContainer.notificationServiceProvider);
}
