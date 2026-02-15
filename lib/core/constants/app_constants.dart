/// Application-wide constants
class AppConstants {
  // App Info
  static const String appName = 'Al-Mansour Al-Mahsiri';
  static const String packageName = 'com.mansour.family';
  
  // Pagination
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;
  
  // Financial Rules
  static const int defaultPenaltyMonthsLimit = 3;
  static const double minimumLoanAmount = 100.0;
  static const double maximumLoanAmount = 10000.0;
  
  // QR Code
  static const int qrCodeSize = 300;
  static const String qrCodePrefix = 'MANSOUR_';
  
  // Image Upload
  static const int maxImageSizeBytes = 5 * 1024 * 1024; // 5MB
  static const List<String> allowedImageExtensions = ['jpg', 'jpeg', 'png'];
  
  // Background Tasks
  static const String dailyWalletCheckTask = 'daily_wallet_check';
  static const String monthlyFeeDeductionTask = 'monthly_fee_deduction';
  
  // Notification Channels
  static const String transactionChannelId = 'transactions';
  static const String transactionChannelName = 'Transaction Notifications';
  static const String urgentChannelId = 'urgent';
  static const String urgentChannelName = 'Urgent Notifications';
  
  // Blood Types
  static const List<String> bloodTypes = [
    'A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-'
  ];
  
  // Permissions
  static const String canManageFunds = 'can_manage_funds';
  static const String canApprovePayments = 'can_approve_payments';
  static const String canPostContent = 'can_post_content';
  static const String canManageUsers = 'can_manage_users';
  static const String canSendUrgentNotifications = 'can_send_urgent_notifications';
  
  // Default Values
  static const String defaultLanguage = 'ar';
  static const String defaultCurrency = 'SAR';
}
