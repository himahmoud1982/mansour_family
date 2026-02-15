import 'package:fpdart/fpdart.dart';
import 'package:mansour_family/core/error/failures.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

/// Interface for Notification Service
/// Handles local notifications using flutter_local_notifications
/// Supports Android 13+ permissions and iOS configuration
abstract class INotificationService {
  /// Initialize notification service
  /// Sets up Android and iOS notification channels
  /// Requests permissions on Android 13+
  Future<Either<Failure, void>> initialize();

  /// Show instant notification
  /// Displays notification immediately
  Future<Either<Failure, void>> showInstantNotification({
    required int id,
    required String title,
    required String body,
    String? payload,
    String? channelId,
  });

  /// Schedule notification for future delivery
  /// Creates scheduled notification with delay or specific time
  Future<Either<Failure, void>> scheduleNotification({
    required int id,
    required String title,
    required String body,
    required DateTime scheduledDate,
    String? payload,
    String? channelId,
  });

  /// Schedule recurring notification
  /// Creates notification that repeats at specified intervals
  Future<Either<Failure, void>> scheduleRecurringNotification({
    required int id,
    required String title,
    required String body,
    required RepeatInterval repeatInterval,
    String? payload,
    String? channelId,
  });

  /// Cancel specific notification by ID
  Future<Either<Failure, void>> cancelNotification(int id);

  /// Cancel all notifications
  Future<Either<Failure, void>> cancelAllNotifications();

  /// Get pending notifications
  Future<List<PendingNotificationRequest>> getPendingNotifications();

  /// Check if notifications are enabled
  Future<bool> areNotificationsEnabled();

  /// Request notification permissions (Android 13+)
  Future<bool> requestPermissions();

  /// Create notification channel (Android)
  Future<Either<Failure, void>> createNotificationChannel({
    required String channelId,
    required String channelName,
    required String channelDescription,
    Importance importance = Importance.high,
    bool playSound = true,
    bool enableVibration = true,
  });

  /// Show transaction status notification
  /// Specialized notification for payment approvals/rejections
  Future<Either<Failure, void>> showTransactionNotification({
    required String transactionId,
    required String status,
    required double amount,
    String? rejectionReason,
  });

  /// Show urgent blood donation request notification
  /// Specialized notification for blood bank emergencies
  Future<Either<Failure, void>> showBloodDonationRequest({
    required String bloodType,
    required String hospitalName,
    String? urgencyLevel,
  });

  /// Show event reminder notification
  /// Specialized notification for upcoming events
  Future<Either<Failure, void>> showEventReminder({
    required String eventName,
    required DateTime eventDate,
    required String eventLocation,
  });

  /// Show wallet suspension notification
  /// Specialized notification for 3-month rule violations
  Future<Either<Failure, void>> showWalletSuspensionNotification({
    required String fundName,
    required double outstandingAmount,
  });
}
