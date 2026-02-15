import 'package:flutter/material.dart';
import 'package:mansour_family/features/admin/presentation/screens/admin_dashboard_screen.dart';
import 'package:mansour_family/features/admin/presentation/screens/admin_transaction_detail_screen.dart';
import 'package:mansour_family/features/admin/presentation/screens/admin_transaction_list_screen.dart';
import 'package:mansour_family/features/admin/presentation/screens/admin_user_approval_screen.dart';
import 'package:mansour_family/features/auth/presentation/screens/forgot_password_screen.dart';
import 'package:mansour_family/features/auth/presentation/screens/login_screen.dart';
import 'package:mansour_family/features/auth/presentation/screens/pending_approval_screen.dart';
import 'package:mansour_family/features/auth/presentation/screens/register_screen.dart';
import 'package:mansour_family/features/auth/presentation/screens/seed_super_admin_screen.dart';
import 'package:mansour_family/features/auth/presentation/screens/splash_screen.dart';
import 'package:mansour_family/features/auth/presentation/screens/user_details_screen.dart';
import 'package:mansour_family/features/auth/presentation/screens/whitelist_management_screen.dart';
import 'package:mansour_family/features/funds/data/models/fund_model.dart';
import 'package:mansour_family/features/funds/presentation/screens/create_fund_screen.dart';
import 'package:mansour_family/features/funds/presentation/screens/edit_fund_screen.dart';
import 'package:mansour_family/features/funds/presentation/screens/fund_detail_screen.dart';
import 'package:mansour_family/features/funds/presentation/screens/fund_list_screen.dart';
import 'package:mansour_family/features/transactions/presentation/screens/loan_request_screen.dart';
import 'package:mansour_family/features/transactions/presentation/screens/payment_screen.dart';
import 'package:mansour_family/features/user/presentation/screens/user_dashboard_screen.dart';

/// Centralized AppRouter
/// 
/// Manages all navigation paths and type-safe argument passing throughout the app.
/// This ensures consistent navigation and prevents crashes from undefined routes.
class AppRouter {
  // Route Names - Auth
  static const String splash = '/';
  static const String login = '/login';
  static const String register = '/register';
  static const String forgotPassword = '/forgot-password';
  static const String pendingApproval = '/pending-approval';
  static const String seedSuperAdmin = '/seed-super-admin';
  static const String userDetails = '/user-details';
  static const String whitelistManagement = '/whitelist-management';

  // Route Names - Dashboards
  static const String adminDashboard = '/admin-dashboard';
  static const String userDashboard = '/user-dashboard';

  // Route Names - Funds
  static const String fundList = '/fund-list';
  static const String fundDetail = '/fund-detail';
  static const String createFund = '/create-fund';
  static const String editFund = '/edit-fund';

  // Route Names - Transactions
  static const String payment = '/payment';
  static const String loanRequest = '/loan-request';

  // Route Names - Admin
  static const String adminUserApproval = '/admin-user-approval';
  static const String adminTransactionList = '/admin-transaction-list';
  static const String adminTransactionDetail = '/admin-transaction-detail';

  /// Route Generator
  /// 
  /// Handles all navigation with type-safe argument passing.
  /// Returns appropriate MaterialPageRoute or error route for unknown paths.
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      // Auth Routes
      case splash:
        return MaterialPageRoute(
          builder: (_) => const SplashScreen(),
          settings: settings,
        );

      case login:
        return MaterialPageRoute(
          builder: (_) => const LoginScreen(),
          settings: settings,
        );

      case register:
        return MaterialPageRoute(
          builder: (_) => const RegisterScreen(),
          settings: settings,
        );

      case forgotPassword:
        return MaterialPageRoute(
          builder: (_) => const ForgotPasswordScreen(),
          settings: settings,
        );

      case pendingApproval:
        return MaterialPageRoute(
          builder: (_) => const PendingApprovalScreen(),
          settings: settings,
        );

      case seedSuperAdmin:
        return MaterialPageRoute(
          builder: (_) => const SeedSuperAdminScreen(),
          settings: settings,
        );

      case userDetails:
        final args = settings.arguments;
        if (args is String) {
          return MaterialPageRoute(
            builder: (_) => UserDetailsScreen(userId: args),
            settings: settings,
          );
        }
        return _errorRoute('Invalid arguments for userDetails: expected String userId');

      case whitelistManagement:
        return MaterialPageRoute(
          builder: (_) => const WhitelistManagementScreen(),
          settings: settings,
        );

      // Dashboard Routes
      case adminDashboard:
        return MaterialPageRoute(
          builder: (_) => const AdminDashboardScreen(),
          settings: settings,
        );

      case userDashboard:
        return MaterialPageRoute(
          builder: (_) => const UserDashboardScreen(),
          settings: settings,
        );

      // Fund Routes
      case fundList:
        return MaterialPageRoute(
          builder: (_) => const FundListScreen(),
          settings: settings,
        );

      case fundDetail:
        final args = settings.arguments;
        if (args is Map<String, dynamic> && args.containsKey('fundId')) {
          return MaterialPageRoute(
            builder: (_) => FundDetailScreen(fundId: args['fundId'] as String),
            settings: settings,
          );
        }
        return _errorRoute('Invalid arguments for fundDetail: expected Map with fundId');

      case createFund:
        return MaterialPageRoute(
          builder: (_) => const CreateFundScreen(),
          settings: settings,
        );

      case editFund:
        final args = settings.arguments;
        if (args is FundModel) {
          return MaterialPageRoute(
            builder: (_) => EditFundScreen(fundToEdit: args),
            settings: settings,
          );
        }
        if (args is Map<String, dynamic> && args.containsKey('fundId')) {
          // If fundId is passed, we need to fetch the fund first
          // This is handled by the screen itself via provider
          return MaterialPageRoute(
            builder: (_) => EditFundScreen(fundToEdit: args['fundModel'] as FundModel),
            settings: settings,
          );
        }
        return _errorRoute('Invalid arguments for editFund: expected FundModel');

      // Transaction Routes
      case payment:
        return MaterialPageRoute(
          builder: (_) => const PaymentScreen(),
          settings: settings,
        );

      case loanRequest:
        return MaterialPageRoute(
          builder: (_) => const LoanRequestScreen(),
          settings: settings,
        );

      // Admin Routes
      case adminUserApproval:
        return MaterialPageRoute(
          builder: (_) => const AdminUserApprovalScreen(),
          settings: settings,
        );

      case adminTransactionList:
        return MaterialPageRoute(
          builder: (_) => const AdminTransactionListScreen(),
          settings: settings,
        );

      case adminTransactionDetail:
        final args = settings.arguments;
        if (args is String) {
          return MaterialPageRoute(
            builder: (_) => AdminTransactionDetailScreen(transactionId: args),
            settings: settings,
          );
        }
        return _errorRoute('Invalid arguments for adminTransactionDetail: expected String transactionId');

      // Default/Error Route
      default:
        return _errorRoute('No route defined for ${settings.name}');
    }
  }

  /// Error Route
  /// 
  /// Displays a user-friendly error screen when navigation fails.
  static Route<dynamic> _errorRoute(String message) {
    return MaterialPageRoute(
      builder: (_) => Scaffold(
        appBar: AppBar(
          title: const Text('Navigation Error'),
          backgroundColor: Colors.red,
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.error_outline,
                  size: 64,
                  color: Colors.red,
                ),
                const SizedBox(height: 16),
                const Text(
                  'Navigation Error',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  message,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 16),
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: () => Navigator.pop(_),
                  child: const Text('Go Back'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
