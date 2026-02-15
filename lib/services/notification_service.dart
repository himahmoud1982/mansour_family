import 'dart:io';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tz_data;
import 'package:fpdart/fpdart.dart';
import 'package:mansour_family/core/error/failures.dart';
import 'package:mansour_family/core/constants/app_constants.dart';
import 'i_notification_service.dart';

/// Implementation of Notification Service
/// Handles local notifications using flutter_local_notifications
/// Supports Android 13+ permissions and iOS configuration
class NotificationService implements INotificationService {
  final FlutterLocalNotificationsPlugin _notificationsPlugin =
      FlutterLocalNotificationsPlugin();

  bool _isInitialized = false;

  @override
  Future<Either<Failure, void>> initialize() async {
    if (_isInitialized) return const Right(null);

    try {
      // Initialize timezone data for scheduled notifications
      tz_data.initializeTimeZones();
      tz.setLocalLocation(tz.getLocation('Asia/Amman'));

      // Android initialization settings
      const AndroidInitializationSettings initializationSettingsAndroid =
          AndroidInitializationSettings('@mipmap/ic_launcher');

      // iOS initialization settings
      const DarwinInitializationSettings initializationSettingsIOS =
          DarwinInitializationSettings(
        requestAlertPermission: true,
        requestBadgePermission: true,
        requestSoundPermission: true,
      );

      // Combined initialization settings
      const InitializationSettings initializationSettings =
          InitializationSettings(
        android: initializationSettingsAndroid,
        iOS: initializationSettingsIOS,
      );

      // Initialize plugin
      await _notificationsPlugin.initialize(
        initializationSettings,
        onDidReceiveNotificationResponse: _onNotificationTap,
      );

      // Create default notification channels
      await _createDefaultChannels();

      // Request permissions on Android 13+
      await requestPermissions();

      _isInitialized = true;
      print('NotificationService: Initialized successfully');
      return const Right(null);
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> showInstantNotification({
    required int id,
    required String title,
    required String body,
    String? payload,
    String? channelId,
  }) async {
    try {
      final notificationDetails = _getNotificationDetails(channelId);

      await _notificationsPlugin.show(
        id,
        title,
        body,
        notificationDetails,
        payload: payload,
      );

      print('NotificationService: Showed instant notification #$id');
      return const Right(null);
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> scheduleNotification({
    required int id,
    required String title,
    required String body,
    required DateTime scheduledDate,
    String? payload,
    String? channelId,
  }) async {
    try {
      final notificationDetails = _getNotificationDetails(channelId);

      await _notificationsPlugin.zonedSchedule(
        id,
        title,
        body,
        tz.TZDateTime.from(scheduledDate, tz.local),
        notificationDetails,
        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation.absoluteTime,
        matchDateTimeComponents: DateTimeComponents.time,
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      );

      print('NotificationService: Scheduled notification #$id for $scheduledDate');
      return const Right(null);
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> scheduleRecurringNotification({
    required int id,
    required String title,
    required String body,
    required RepeatInterval repeatInterval,
    String? payload,
    String? channelId,
  }) async {
    try {
      final notificationDetails = _getNotificationDetails(channelId);

      // Convert repeat interval to DateTimeComponents
      DateTimeComponents? components;
      switch (repeatInterval) {
        case RepeatInterval.everyMinute:
          components = DateTimeComponents.time;
          break;
        case RepeatInterval.hourly:
          components = DateTimeComponents.time;
          break;
        case RepeatInterval.daily:
          components = DateTimeComponents.time;
          break;
        case RepeatInterval.weekly:
          components = DateTimeComponents.dayOfWeekAndTime;
          break;
      }

      await _notificationsPlugin.zonedSchedule(
        id,
        title,
        body,
        tz.TZDateTime.now(tz.local).add(const Duration(seconds: 5)),
        notificationDetails,
        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation.absoluteTime,
        matchDateTimeComponents: components,
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      );

      print('NotificationService: Scheduled recurring notification #$id');
      return const Right(null);
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> cancelNotification(int id) async {
    try {
      await _notificationsPlugin.cancel(id);
      print('NotificationService: Cancelled notification #$id');
      return const Right(null);
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> cancelAllNotifications() async {
    try {
      await _notificationsPlugin.cancelAll();
      print('NotificationService: Cancelled all notifications');
      return const Right(null);
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Future<List<PendingNotificationRequest>> getPendingNotifications() async {
    try {
      final pendingNotifications =
          await _notificationsPlugin.pendingNotificationRequests();
      
      return pendingNotifications;
    } catch (e) {
      return [];
    }
  }

  @override
  Future<bool> areNotificationsEnabled() async {
    if (Platform.isAndroid) {
      final result = await _notificationsPlugin
          .resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin>()
          ?.areNotificationsEnabled();
      return result ?? false;
    } else if (Platform.isIOS) {
      final result = await _notificationsPlugin
          .resolvePlatformSpecificImplementation<
              IOSFlutterLocalNotificationsPlugin>()
          ?.checkPermissions();
      return result?.isEnabled ?? false;
    }
    return false;
  }

  @override
  Future<bool> requestPermissions() async {
    if (Platform.isAndroid) {
      final androidPlugin = _notificationsPlugin
          .resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin>();
      
      if (androidPlugin != null) {
        final result = await androidPlugin.requestNotificationsPermission();
        print('NotificationService: Android permission granted: $result');
        return result ?? false;
      }
    } else if (Platform.isIOS) {
      final iosPlugin = _notificationsPlugin
          .resolvePlatformSpecificImplementation<
              IOSFlutterLocalNotificationsPlugin>();
      
      if (iosPlugin != null) {
        final result = await iosPlugin.requestPermissions(
          alert: true,
          badge: true,
          sound: true,
        );
        print('NotificationService: iOS permission granted: $result');
        return result ?? false;
      }
    }
    return false;
  }

  @override
  Future<Either<Failure, void>> createNotificationChannel({
    required String channelId,
    required String channelName,
    required String channelDescription,
    Importance importance = Importance.defaultImportance,
    bool playSound = true,
    bool enableVibration = true,
  }) async {
    try {
      if (!Platform.isAndroid) return const Right(null);

      final androidPlugin = _notificationsPlugin
          .resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin>();

      if (androidPlugin != null) {
        final AndroidNotificationChannel channel = AndroidNotificationChannel(
          channelId,
          channelName,
          description: channelDescription,
          importance: _convertImportance(importance),
          playSound: playSound,
          enableVibration: enableVibration,
        );

        await androidPlugin.createNotificationChannel(channel);
        print('NotificationService: Created channel $channelId');
      }

      return const Right(null);
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> showTransactionNotification({
    required String transactionId,
    required String status,
    required double amount,
    String? rejectionReason,
  }) async {
    try {
      String title;
      String body;

      // TODO: Localize these messages using easy_localization
      switch (status.toLowerCase()) {
        case 'approved':
          title = 'تمت الموافقة على المعاملة';
          body = 'تمت الموافقة على معاملة بقيمة $amount ${AppConstants.defaultCurrency}';
          break;
        case 'rejected':
          title = 'تم رفض المعاملة';
          body = rejectionReason ?? 
              'تم رفض معاملة بقيمة $amount ${AppConstants.defaultCurrency}';
          break;
        default:
          title = 'تحديث المعاملة';
          body = 'تم تحديث حالة المعاملة $transactionId';
      }

      return await showInstantNotification(
        id: transactionId.hashCode,
        title: title,
        body: body,
        channelId: AppConstants.transactionChannelId,
        payload: transactionId,
      );
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> showBloodDonationRequest({
    required String bloodType,
    required String hospitalName,
    String? urgencyLevel,
  }) async {
    try {
      final urgency = urgencyLevel ?? 'عاجل';
      
      // TODO: Localize this message using easy_localization
      final title = '🚨 طلب تبرع بالدم ($urgency)';
      final body = 'فصيلة الدم المطلوبة: $bloodType\nالمستشفى: $hospitalName';

      return await showInstantNotification(
        id: DateTime.now().millisecondsSinceEpoch ~/ 1000,
        title: title,
        body: body,
        channelId: AppConstants.urgentChannelId,
      );
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> showEventReminder({
    required String eventName,
    required DateTime eventDate,
    required String eventLocation,
  }) async {
    try {
      // TODO: Localize this message using easy_localization
      final title = 'تذكير: $eventName';
      final body = 'التاريخ: ${_formatDate(eventDate)}\nالمكان: $eventLocation';

      return await showInstantNotification(
        id: eventName.hashCode,
        title: title,
        body: body,
      );
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> showWalletSuspensionNotification({
    required String fundName,
    required double outstandingAmount,
  }) async {
    try {
      // TODO: Localize this message using easy_localization
      final title = '⚠️ تعليق المحفظة';
      final body = 'تم تعليق محفظتك في صندوق $fundName بسبب رصيد مستحق قدره $outstandingAmount ${AppConstants.defaultCurrency}';

      return await showInstantNotification(
        id: fundName.hashCode,
        title: title,
        body: body,
        channelId: AppConstants.urgentChannelId,
      );
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  // Private helper methods

  NotificationDetails _getNotificationDetails(String? channelId) {
    final defaultChannelId = channelId ?? AppConstants.transactionChannelId;

    return NotificationDetails(
      android: AndroidNotificationDetails(
        defaultChannelId,
        defaultChannelId,
        channelDescription: 'Notifications for $defaultChannelId',
        importance: Importance.high,
        priority: Priority.high,
      ),
      iOS: const DarwinNotificationDetails(),
    );
  }

  Future<void> _createDefaultChannels() async {
    // Transaction notifications channel
    await createNotificationChannel(
      channelId: AppConstants.transactionChannelId,
      channelName: AppConstants.transactionChannelName,
      channelDescription: 'Notifications for financial transactions',
      importance: Importance.high,
    );

    // Urgent notifications channel
    await createNotificationChannel(
      channelId: AppConstants.urgentChannelId,
      channelName: AppConstants.urgentChannelName,
      channelDescription: 'Urgent notifications for emergencies',
      importance: Importance.max,
    );
  }

  void _onNotificationTap(NotificationResponse response) {
    // TODO: Handle notification tap
    // - Navigate to appropriate screen based on payload
    // - Handle deep links
    print('NotificationService: Notification tapped with payload: ${response.payload}');
  }

  Importance _convertImportance(Importance importance) {
    return importance;
  }

  String _formatDate(DateTime date) {
    // TODO: Localize date format
    return '${date.day}/${date.month}/${date.year}';
  }
}
