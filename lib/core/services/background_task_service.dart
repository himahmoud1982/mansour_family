import 'dart:io';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:workmanager/workmanager.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:mansour_family/firebase_options.dart';
import 'package:mansour_family/features/transactions/domain/usecases/check_wallet_suspension_usecase.dart';
import 'package:mansour_family/features/transactions/domain/usecases/deduct_monthly_fee_usecase.dart';
import 'package:mansour_family/features/transactions/data/repositories/transaction_repository_impl.dart';
import 'package:mansour_family/features/funds/data/repositories/fund_repository_impl.dart';
import 'package:mansour_family/features/user/data/repositories/user_repository_impl.dart';
import 'package:mansour_family/features/funds/data/models/fund_model.dart';

/// Background Task Service
/// 
/// Handles automated background tasks for the family wallet app:
/// - Daily wallet check (3-month rule enforcement)
/// - Monthly fee deduction
/// 
/// Uses Workmanager for scheduling tasks that run even when the app is closed.
/// Follows Clean Architecture - interacts with Use Cases only (Domain Layer).
class BackgroundTaskService {
  // Task identifiers
  static const String dailyWalletCheckTask = 'dailyWalletCheck';
  static const String monthlyFeeDeductionTask = 'monthlyFeeDeduction';

  // SharedPreferences keys for idempotency
  static const String lastDailyCheckKey = 'last_daily_wallet_check';
  static const String lastMonthlyDeductionKey = 'last_monthly_fee_deduction';

  // Notification channel ID
  static const String notificationChannelId = 'background_tasks_channel';

  /// Initialize the background task service
  /// 
  /// Must be called from main.dart after Firebase initialization
  static Future<void> initialize() async {
    try {
      // Initialize local notifications
      await _initializeNotifications();

      // Initialize Workmanager
      await Workmanager().initialize(
        callbackDispatcher,
        isInDebugMode: false, // Set to true for testing
      );

      // Register periodic tasks
      await _registerTasks();

      print('BackgroundTaskService: Initialized successfully');
    } catch (e) {
      print('BackgroundTaskService: Initialization failed - $e');
      rethrow;
    }
  }

  /// Initialize local notifications
  static Future<void> _initializeNotifications() async {
    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const DarwinInitializationSettings initializationSettingsDarwin =
        DarwinInitializationSettings();

    const InitializationSettings initializationSettings = InitializationSettings(
      android: initializationSettingsAndroid,
      iOS: initializationSettingsDarwin,
    );

    final FlutterLocalNotificationsPlugin notificationsPlugin =
        FlutterLocalNotificationsPlugin();

    await notificationsPlugin.initialize(initializationSettings);

    // Create notification channel for Android
    const AndroidNotificationChannel channel = AndroidNotificationChannel(
      notificationChannelId,
      'Background Tasks',
      description: 'Notifications for automated background tasks',
      importance: Importance.high,
    );

    await notificationsPlugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);
  }

  /// Register all periodic background tasks
  static Future<void> _registerTasks() async {
    // Daily wallet check - runs every 24 hours at 2 AM
    await Workmanager().registerPeriodicTask(
      dailyWalletCheckTask,
      dailyWalletCheckTask,
      frequency: const Duration(hours: 24),
      constraints: Constraints(
        networkType: NetworkType.connected,
        requiresBatteryNotLow: true,
      ),
      initialDelay: const Duration(hours: 2), // Start at 2 AM
    );

    // Monthly fee deduction - runs every 24 hours (checks if it's the 1st)
    await Workmanager().registerPeriodicTask(
      monthlyFeeDeductionTask,
      monthlyFeeDeductionTask,
      frequency: const Duration(hours: 24),
      constraints: Constraints(
        networkType: NetworkType.connected,
        requiresBatteryNotLow: true,
      ),
      initialDelay: const Duration(hours: 1), // Start at 1 AM
    );

    print('BackgroundTaskService: Tasks registered successfully');
  }

  /// Cancel all background tasks
  static Future<void> cancelAllTasks() async {
    await Workmanager().cancelAll();
    print('BackgroundTaskService: All tasks cancelled');
  }

  /// Manually trigger a task for testing purposes
  static Future<void> triggerTask(String taskName) async {
    Workmanager().executeTask((task, inputData) async {
      return await _executeTaskLogic(task, inputData);
    });
  }

  /// Show local notification
  static Future<void> _showNotification({
    required String title,
    required String body,
  }) async {
    final FlutterLocalNotificationsPlugin notificationsPlugin =
        FlutterLocalNotificationsPlugin();

    const NotificationDetails notificationDetails = NotificationDetails(
      android: AndroidNotificationDetails(
        notificationChannelId,
        'Background Tasks',
        channelDescription: 'Notifications for automated background tasks',
        importance: Importance.high,
        priority: Priority.high,
      ),
      iOS: DarwinNotificationDetails(),
    );

    await notificationsPlugin.show(
      DateTime.now().millisecondsSinceEpoch ~/ 1000,
      title,
      body,
      notificationDetails,
    );
  }
}

/// Callback Dispatcher for Workmanager
/// 
/// This is a top-level function that Workmanager calls when a task is triggered.
/// It must be annotated with @pragma('vm:entry-point') to work correctly.
@pragma('vm:entry-point')
void callbackDispatcher() {
  Workmanager().executeTask((task, inputData) async {
    print('BackgroundTaskService: Executing task - $task');

    try {
      // Initialize Firebase (required for background tasks)
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );

      // Execute the task logic
      final result = await _executeTaskLogic(task, inputData);

      print('BackgroundTaskService: Task completed - $task');
      return result;
    } catch (e) {
      print('BackgroundTaskService: Task failed - $task, Error: $e');
      return Future.value(false);
    }
  });
}

/// Execute the logic for a specific task
/// 
/// Returns true if the task completed successfully, false otherwise.
Future<bool> _executeTaskLogic(String task, dynamic inputData) async {
  final prefs = await SharedPreferences.getInstance();

  switch (task) {
    case BackgroundTaskService.dailyWalletCheckTask:
      return await _performDailyWalletCheck(prefs);

    case BackgroundTaskService.monthlyFeeDeductionTask:
      return await _performMonthlyFeeDeduction(prefs);

    default:
      print('BackgroundTaskService: Unknown task - $task');
      return false;
  }
}

/// Perform daily wallet check (3-month rule enforcement)
/// 
/// Logic:
/// 1. Check idempotency (only run once per day)
/// 2. Execute CheckWalletSuspensionUseCase
/// 3. Notify admin if any users were suspended
Future<bool> _performDailyWalletCheck(SharedPreferences prefs) async {
  try {
    print('BackgroundTaskService: Starting daily wallet check...');

    // Idempotency check - only run once per day
    final lastCheck = prefs.getString(BackgroundTaskService.lastDailyCheckKey);
    final today = DateTime.now().toIso8601String().split('T')[0];

    if (lastCheck == today) {
      print('BackgroundTaskService: Daily check already performed today');
      return true;
    }

    // Initialize repositories and use case
    final fundRepository = FundRepositoryImpl();
    final userRepository = UserRepositoryImpl();
    final checkWalletSuspensionUseCase = CheckWalletSuspensionUseCase(
      fundRepository,
      userRepository,
    );

    // Execute the use case
    final result = await checkWalletSuspensionUseCase();

    return result.fold(
      (failure) {
        print('BackgroundTaskService: Daily check failed - ${failure.toString()}');
        return false;
      },
      (data) async {
        final suspendedCount = data['suspendedCount'] as int;
        final suspendedUsers = data['suspendedUsers'] as List<String>;

        if (suspendedCount > 0) {
          print('BackgroundTaskService: Suspended $suspendedCount users');
          
          // Notify admin about suspensions
          await BackgroundTaskService._showNotification(
            title: 'Wallet Suspensions',
            body: '$suspendedCount user(s) suspended due to 3-month rule violation',
          );
        } else {
          print('BackgroundTaskService: No users to suspend');
        }

        // Update last check timestamp
        await prefs.setString(BackgroundTaskService.lastDailyCheckKey, today);

        print('BackgroundTaskService: Daily wallet check completed');
        return true;
      },
    );
  } catch (e) {
    print('BackgroundTaskService: Daily wallet check failed - $e');
    return false;
  }
}

/// Perform monthly fee deduction
/// 
/// Logic:
/// 1. Check if today is the 1st of the month
/// 2. Check idempotency (only run once per month)
/// 3. Get all funds with mandatory fee
/// 4. Execute DeductMonthlyFeeUseCase for each fund
/// 5. Notify admin if any deductions were made
Future<bool> _performMonthlyFeeDeduction(SharedPreferences prefs) async {
  try {
    print('BackgroundTaskService: Starting monthly fee deduction...');

    final now = DateTime.now();

    // Only run on the 1st of the month
    if (now.day != 1) {
      print('BackgroundTaskService: Not the 1st of the month, skipping');
      return true;
    }

    // Idempotency check - only run once per month
    final lastDeduction = prefs.getString(BackgroundTaskService.lastMonthlyDeductionKey);
    final currentMonth = '${now.year}-${now.month.toString().padLeft(2, '0')}';

    if (lastDeduction == currentMonth) {
      print('BackgroundTaskService: Monthly deduction already performed this month');
      return true;
    }

    // Initialize repository and use case
    final fundRepository = FundRepositoryImpl();
    final userRepository = UserRepositoryImpl();
    final transactionRepository = TransactionRepositoryImpl(
      fundRepository: fundRepository,
      userRepository: userRepository,
    );
    final deductMonthlyFeeUseCase = DeductMonthlyFeeUseCase(transactionRepository);

    // Get all funds
    final fundsResult = await fundRepository.getAllFunds();

    return fundsResult.fold(
      (failure) {
        print('BackgroundTaskService: Failed to get funds - ${failure.toString()}');
        return false;
      },
      (funds) async {
        int totalDeductions = 0;

        // Process each fund that has mandatory fee
        for (final fund in funds) {
          if (fund.config.hasMandatoryFee && fund.rules.monthlyFee > 0) {
            // Use batch deduction for efficiency
            final batchResult = await transactionRepository.batchDeductMonthlySubscription(
              fundId: fund.fundId,
              adminId: 'system', // System user
              month: now.month,
              year: now.year,
            );

            batchResult.fold(
              (failure) {
                print('BackgroundTaskService: Failed to deduct for fund ${fund.fundId} - ${failure.toString()}');
              },
              (count) {
                totalDeductions += count;
                print('BackgroundTaskService: Deducted fees from $count users in fund ${fund.fundId}');
              },
            );
          }
        }

        if (totalDeductions > 0) {
          // Notify admin about deductions
          await BackgroundTaskService._showNotification(
            title: 'Monthly Fee Deduction',
            body: 'Successfully deducted fees from $totalDeductions user(s)',
          );
        } else {
          print('BackgroundTaskService: No deductions performed');
        }

        // Update last deduction timestamp
        await prefs.setString(BackgroundTaskService.lastMonthlyDeductionKey, currentMonth);

        print('BackgroundTaskService: Monthly fee deduction completed');
        return true;
      },
    );
  } catch (e) {
    print('BackgroundTaskService: Monthly fee deduction failed - $e');
    return false;
  }
}
