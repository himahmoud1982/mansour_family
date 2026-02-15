# 🌳 Al-Mansour Family App - Master Plan
> **Overall Progress:** 55% Complete
> **Current Focus:** Complete Phase 2 (Audit Logging) and Phase 3 (Fund Management Screens)

A premium, bilingual (Arabic/English) mobile application serving as a comprehensive ERP for family funds, social hub, genealogy visualizer, and monetized via Google AdMob.

---

## 📊 Project Status Overview

**Current Phase:** Week 2 - Phase 2 & 3 In Progress 🚧
**Architecture:** Clean Architecture (Data/Domain/Presentation layers)
**Firebase Plan:** Spark (Free) - Client-side automation
**Last Updated:** 2026-02-15

---

## 📝 Recent Changes

### 2026-02-15 - Fund List & Edit Screens Implementation ✅
**Implemented:**
- ✅ Created [`FundListScreen`](lib/features/funds/presentation/screens/fund_list_screen.dart:1) - Main entry point for browsing funds
  - ✅ Clean list of cards with fund icon, name, and description
  - ✅ Brief "Creation Reason" (1 line) displayed
  - ✅ Feature badges for: canLend, hasMandatoryFee, allowDonations, requiresGuarantor, distributesProfits
  - ✅ User View: Tapping a card opens FundDetailScreen
  - ✅ Admin View: Shows "Edit" (Pencil) button on each card
  - ✅ FAB (Floating Action Button): Visible ONLY for Admins → Navigates to CreateFundScreen
  - ✅ Skeleton Loader while funds are fetching
  - ✅ "No Funds" state with nice illustration/message
  - ✅ RefreshIndicator for manual refresh
  - ✅ Error state handling
- ✅ Created [`EditFundScreen`](lib/features/funds/presentation/screens/edit_fund_screen.dart:1) - Admin-only fund editing
  - ✅ Pre-filled form with existing fund data
  - ✅ 3-step Stepper UI: Basic Info, Configuration, Manifest
  - ✅ Allows modifying FundConfig (Rules): canLend, hasMandatoryFee, allowDonations, requiresGuarantor, distributesProfits
  - ✅ Allows modifying FundManifest (Goals): creationReason, goals, resolutions
  - ✅ Triggers fundNotifier.updateFund() which calls FundRepository.updateFund
  - ✅ Full validation (at least one goal required)
  - ✅ Success/error snackbars for feedback
  - ✅ Dynamic goal/resolution management (add/remove)

**Files Created:**
- [`lib/features/funds/presentation/screens/fund_list_screen.dart`](lib/features/funds/presentation/screens/fund_list_screen.dart:1)
- [`lib/features/funds/presentation/screens/edit_fund_screen.dart`](lib/features/funds/presentation/screens/edit_fund_screen.dart:1)

**Files Modified:**
- [`PROJECT_MASTER_PLAN.md`](PROJECT_MASTER_PLAN.md:1) - Updated Phase 3.4 status to 100% complete

**⚠️ KNOWN ISSUE:** Navigation routes (`/fund-list`, `/edit-fund`, `/create-fund`, `/fund-detail`) are used in the screens but not configured in [`main.dart`](lib/main.dart:1). The MaterialApp needs an `onGenerateRoute` handler to properly handle these named routes.

**Result:** Fund management workflow complete - users can browse all funds, admins can create/edit funds with full configuration control, and the fund list serves as the main entry point for fund-related operations.

### 2026-02-11 - Modular Fund Management Screens Implementation ✅
**Implemented:**
- ✅ Created [`CreateFundScreen`](lib/features/funds/presentation/screens/create_fund_screen.dart:1) - Admin-only fund creation with modular configuration
  - ✅ Stepper UI with 3 steps: Basic Info, Configuration, Manifest
  - ✅ Icon picker for fund selection (16 predefined icons)
  - ✅ FundConfig toggles: canLend, hasMandatoryFee, allowDonations, requiresGuarantor, distributesProfits
  - ✅ FundManifest fields: creationReason, dynamic goals list, dynamic resolutions list
  - ✅ Validation for at least one goal
  - ✅ Olive/Gold theme with soft shadows and rounded corners
- ✅ Created [`FundDetailScreen`](lib/features/funds/presentation/screens/fund_detail_screen.dart:1) - Public fund details with tabbed interface
  - ✅ Tab-based layout: About, Rules, My Wallet
  - ✅ About tab: Displays FundManifest (Reason, Goals, Resolutions)
  - ✅ Rules tab: Shows active FundConfig as badges (✅/❌)
  - ✅ My Wallet tab: User's wallet balance, contributions, withdrawals, and fund total balance
  - ✅ Real-time fund data using fundStreamProvider
  - ✅ Empty, loading, and error states
- ✅ Added localization keys for fund screens in [`ar.json`](assets/translations/ar.json:1) and [`en.json`](assets/translations/en.json:1)
  - ✅ 50+ new keys for fund creation, details, and configuration
  - ✅ Bilingual support (Arabic/English)

**Files Created:**
- [`lib/features/funds/presentation/screens/create_fund_screen.dart`](lib/features/funds/presentation/screens/create_fund_screen.dart:1)
- [`lib/features/funds/presentation/screens/fund_detail_screen.dart`](lib/features/funds/presentation/screens/fund_detail_screen.dart:1)

**Files Modified:**
- [`assets/translations/ar.json`](assets/translations/ar.json:1) - Added fund localization keys
- [`assets/translations/en.json`](assets/translations/en.json:1) - Added fund localization keys
- [`PROJECT_MASTER_PLAN.md`](PROJECT_MASTER_PLAN.md:1) - Updated Phase 2.0 and Phase 3.4 status

**Result:** Modular fund management complete with "Smart Funds" capability - admins can create funds with specific rules (e.g., "Education Fund" that allows loans but no profits), and users can view the Fund's "Manifesto" (Goals & Bylaws).

### 2026-02-11 - Admin Transaction Dashboard Implementation ✅
**Implemented:**
- ✅ Created [`AdminTransactionListScreen`](lib/features/admin/presentation/screens/admin_transaction_list_screen.dart:1) - Admin transaction list with filtering tabs (Pending/Approved/Rejected)
- ✅ Created [`AdminTransactionDetailScreen`](lib/features/admin/presentation/screens/admin_transaction_detail_screen.dart:1) - Transaction detail with proof viewer and approve/reject actions
- ✅ Created [`TransactionActionDialog`](lib/features/admin/presentation/widgets/transaction_action_dialog.dart:1) - Rejection reason dialog for admin actions
- ✅ Updated [`AdminDashboardScreen`](lib/features/admin/presentation/screens/admin_dashboard_screen.dart:1) to navigate to transaction list
- ✅ Added localization keys for admin transaction screens in [`ar.json`](assets/translations/ar.json:1) and [`en.json`](assets/translations/en.json:1)
- ✅ Real-time transaction stream using `pendingTransactionsStreamProvider`
- ✅ Transaction cards with user info, amount, type icon, and relative time
- ✅ Proof image viewer with zoomable dialog
- ✅ Loading overlays during approval/rejection operations
- ✅ Success/error snackbars for feedback

**Files Created:**
- [`lib/features/admin/presentation/screens/admin_transaction_list_screen.dart`](lib/features/admin/presentation/screens/admin_transaction_list_screen.dart:1)
- [`lib/features/admin/presentation/screens/admin_transaction_detail_screen.dart`](lib/features/admin/presentation/screens/admin_transaction_detail_screen.dart:1)
- [`lib/features/admin/presentation/widgets/transaction_action_dialog.dart`](lib/features/admin/presentation/widgets/transaction_action_dialog.dart:1)

**Files Modified:**
- [`lib/features/admin/presentation/screens/admin_dashboard_screen.dart`](lib/features/admin/presentation/screens/admin_dashboard_screen.dart:1) - Added navigation to AdminTransactionListScreen
- [`assets/translations/ar.json`](assets/translations/ar.json:1) - Added admin transaction localization keys
- [`assets/translations/en.json`](assets/translations/en.json:1) - Added admin transaction localization keys

**Result:** Admin "Control Tower" complete with transaction approval workflow, proof viewing, and real-time updates.

### 2026-02-11 - Background Task Service Implementation ✅
**Implemented:**
- ✅ Created [`CheckWalletSuspensionUseCase`](lib/features/transactions/domain/usecases/check_wallet_suspension_usecase.dart:1) - 3-month rule enforcement
- ✅ Refactored [`BackgroundTaskService`](lib/core/services/background_task_service.dart:1) to use Use Cases (Clean Architecture)
- ✅ Added idempotency checks using SharedPreferences to prevent duplicate executions
- ✅ Integrated [`flutter_local_notifications`](pubspec.yaml:42) for admin notifications
- ✅ Updated [`AndroidManifest.xml`](android/app/src/main/AndroidManifest.xml:1) with required permissions (POST_NOTIFICATIONS, VIBRATE, SCHEDULE_EXACT_ALARM)
- ✅ Updated [`Info.plist`](ios/Runner/Info.plist:1) with iOS background modes and notification settings
- ✅ Daily wallet check task (2 AM) - suspends users violating 3-month rule
- ✅ Monthly fee deduction task (1st of month, 1 AM) - deducts fees from active users

**Files Created:**
- [`lib/features/transactions/domain/usecases/check_wallet_suspension_usecase.dart`](lib/features/transactions/domain/usecases/check_wallet_suspension_usecase.dart:1)

**Files Modified:**
- [`lib/core/services/background_task_service.dart`](lib/core/services/background_task_service.dart:1) - Refactored to use Use Cases
- [`android/app/src/main/AndroidManifest.xml`](android/app/src/main/AndroidManifest.xml:1) - Added notification permissions
- [`ios/Runner/Info.plist`](ios/Runner/Info.plist:1) - Added background modes and notification settings

**Result:** Background automation engine complete with Clean Architecture compliance, idempotency, and admin notifications.

### 2026-02-11 - Login Screen Bug Fixes ✅
**Fixed Issues:**
- ✅ Resolved ScreenUtil import and initialization issues
- ✅ Fixed UI scaling errors with `.w` and `.h` extensions
- ✅ Verified `checkUserExists` method in AuthNotifier
- ✅ Confirmed `RegisterScreen` accepts `initialPhone` parameter
- ✅ Fixed linting issues (deprecated `withOpacity` → `withValues`, string interpolation, const constructors)
- ✅ Ensured RTL compatibility with `AlignmentDirectional.centerEnd`

**Files Modified:**
- [`lib/features/auth/presentation/screens/login_screen.dart`](lib/features/auth/presentation/screens/login_screen.dart:1)
- Verified [`lib/features/auth/presentation/providers/auth_provider.dart`](lib/features/auth/presentation/providers/auth_provider.dart:1)
- Verified [`lib/features/auth/presentation/screens/register_screen.dart`](lib/features/auth/presentation/screens/register_screen.dart:1)
- Verified [`lib/main.dart`](lib/main.dart:1) - ScreenUtil initialization confirmed
- Verified [`pubspec.yaml`](pubspec.yaml:1) - flutter_screenutil dependency confirmed

**Result:** Zero linting errors in login_screen.dart, all authentication flow issues resolved.

### 2026-02-11 - ApproveLoanUseCase Implementation ✅
**Implemented:**
- ✅ Created [`ApproveLoanUseCase`](lib/features/transactions/domain/usecases/approve_loan_usecase.dart:1) - Loan approval with schedule creation
- ✅ Added `approveLoanWithSchedule` method to [`TransactionRepository`](lib/features/transactions/domain/repositories/transaction_repository.dart:1) interface
- ✅ Implemented `approveLoanWithSchedule` in [`TransactionRepositoryImpl`](lib/features/transactions/data/repositories/transaction_repository_impl.dart:1) with atomic balance updates
- ✅ Created loan schedule with 12-month default term (configurable)
- ✅ Added `approveLoan` method to [`TransactionNotifier`](lib/features/transactions/presentation/providers/transaction_provider.dart:1) for UI integration
- ✅ Created comprehensive unit tests in [`approve_loan_usecase_test.dart`](test/features/transactions/domain/usecases/approve_loan_usecase_test.dart:1)

**Files Created:**
- [`lib/features/transactions/domain/usecases/approve_loan_usecase.dart`](lib/features/transactions/domain/usecases/approve_loan_usecase.dart:1)
- [`test/features/transactions/domain/usecases/approve_loan_usecase_test.dart`](test/features/transactions/domain/usecases/approve_loan_usecase_test.dart:1)

**Files Modified:**
- [`lib/features/transactions/domain/repositories/transaction_repository.dart`](lib/features/transactions/domain/repositories/transaction_repository.dart:1) - Added approveLoanWithSchedule method
- [`lib/features/transactions/data/repositories/transaction_repository_impl.dart`](lib/features/transactions/data/repositories/transaction_repository_impl.dart:1) - Implemented approveLoanWithSchedule with atomic updates
- [`lib/features/transactions/presentation/providers/transaction_provider.dart`](lib/features/transactions/presentation/providers/transaction_provider.dart:1) - Added approveLoanUseCase provider and approveLoan method

**Result:** Loan approval workflow complete with automatic 12-month payment schedule creation, atomic balance/debt updates, and comprehensive test coverage.

---

## ⚠️ Important Notes

### Clean Architecture Approach
This implementation follows strict clean architecture principles with Data, Domain, and Presentation layers. This may result in more files but ensures maintainability and testability.

### Firebase Spark Plan Compatible
This implementation is designed to work with Firebase's free Spark plan. All automation logic runs client-side instead of using Cloud Functions, keeping costs at zero.

### AdMob Integration
Native Ads require careful implementation to match your app's theme. The custom styling may need adjustments based on your exact design preferences.

### RBAC Complexity
The role-based access control system is comprehensive. Initial setup will require careful configuration of permissions for the first super admin user.

### Financial Calculations
All financial operations use batch writes and transactions to ensure data consistency. Any modifications to the financial engine must maintain ACID properties.

---

## 🗺️ Execution Roadmap

### Phase 1: Project Foundation (100% Complete) 🟢

**Status:** ✅ COMPLETE
**Completion Date:** 2026-02-09
**Documentation:** See [`WEEK_1_IMPLEMENTATION.md`](WEEK_1_IMPLEMENTATION.md:1)

#### Completed Deliverables:
- ✅ Localization Integration (Arabic/English with RTL support)
- ✅ Ad Manager Service (Skeleton)
- ✅ Sync Service (Skeleton)
- ✅ WhatsApp Service (Skeleton)
- ✅ Notification Service (Full Implementation)
- ✅ Dependency Injection Container
- ✅ Testing Infrastructure

#### Infrastructure Ready:
- ✅ Clean Architecture folder structure established
- ✅ All data models created (User, Fund, Wallet, Transaction, Community)
- ✅ Repository interfaces defined
- ✅ Firebase integration configured
- ✅ Riverpod state management setup
- ✅ [`firebase_options.dart`](firebase_options.dart:1) exists
- ✅ [`pubspec.yaml`](pubspec.yaml:1) with assets/fonts configured
- ✅ [`assets/images/family_logo.png`](assets/images/family_logo.png:1) exists

---

### Phase 2: The Engine (Financial Logic & Automation) (81% Complete) 🟡

**Priority:** CRITICAL - Core business logic must be built before UI

**Status:** 🟡 IN PROGRESS (25/31 items complete)

#### 2.0 Modular Funds Architecture (REFACTORED) 📦 (100% Complete)
- ✅ [`FundModel`](lib/features/funds/data/models/fund_model.dart:1) - Removed `FundType` enum
- ✅ `FundConfig` object added to [`FundModel`](lib/features/funds/data/models/fund_model.dart:1)
  - ✅ `canLend` (bool): Toggle for loan functionality
  - ✅ `hasMandatoryFee` (bool): Toggle for monthly fee deduction
  - ✅ `allowDonations` (bool): Toggle for donation acceptance
  - ✅ `requiresGuarantor` (bool): Toggle for guarantor requirement on loans
  - ✅ `distributesProfits` (bool): Toggle for profit distribution
- ✅ `FundManifest` object added to [`FundModel`](lib/features/funds/data/models/fund_model.dart:1)
  - ✅ `creationReason` (String): Why this fund exists
  - ✅ `goals` (List<String>): Objectives of the fund
  - ✅ `resolutions` (List<String>): Decisions or bylaws specific to this fund
- ✅ [`CreateFundScreen`](lib/features/funds/presentation/screens/create_fund_screen.dart:1) - CREATED
  - ✅ Add "Feature Toggles" (Switches) for FundConfig
  - ✅ Add text fields for Reason, Goals, and Initial Resolutions
  - ✅ Dynamic form based on selected toggles
  - ✅ Stepper UI with 3 steps: Basic Info, Configuration, Manifest
  - ✅ Icon picker for fund selection
  - ✅ Validation for at least one goal
- ✅ [`FundDetailScreen`](lib/features/funds/presentation/screens/fund_detail_screen.dart:1) - CREATED
  - ✅ Display FundManifest information
  - ✅ Show active features from FundConfig as badges
  - ✅ View fund resolutions and goals
  - ✅ Tab-based layout: About, Rules, My Wallet
  - ✅ User wallet balance display
  - ✅ Fund total balance display
- ✅ [`FundRepository`](lib/features/funds/domain/repositories/fund_repository.dart:1) - VERIFIED
  - ✅ Methods for managing FundConfig and FundManifest (via FundModel)
  - ✅ Support dynamic feature toggling (via createFund/updateFund)

#### 2.1 Financial Use Cases (Domain Layer) (100% Complete)
- ✅ [`DistributeExpenseUseCase`](lib/features/transactions/domain/usecases/distribute_expense_usecase.dart:1) - Expense splitting logic
- ✅ [`CheckLoanEligibilityUseCase`](lib/features/transactions/domain/usecases/check_loan_eligibility_usecase.dart:1) - Dynamic loan eligibility rule validation
- ✅ [`ProcessTransactionUseCase`](lib/features/transactions/domain/usecases/process_transaction_usecase.dart:1) - Core transaction processing with approval workflow
- ✅ [`ApproveTransactionUseCase`](lib/features/transactions/domain/usecases/approve_transaction_usecase.dart:1) - Admin transaction approval with atomic balance updates
- ✅ [`RejectTransactionUseCase`](lib/features/transactions/domain/usecases/reject_transaction_usecase.dart:1) - Transaction rejection without balance changes
- ✅ [`DeductMonthlyFeeUseCase`](lib/features/transactions/domain/usecases/deduct_monthly_fee_usecase.dart:1) - Automated monthly fee deduction with atomic balance updates
- ✅ [`CheckWalletSuspensionUseCase`](lib/features/transactions/domain/usecases/check_wallet_suspension_usecase.dart:1) - 3-month rule enforcement
- ✅ [`RequestLoanUseCase`](lib/features/transactions/domain/usecases/request_loan_usecase.dart:1) - Loan request creation and validation
- ✅ [`ApproveLoanUseCase`](lib/features/transactions/domain/usecases/approve_loan_usecase.dart:1) - Loan approval with schedule creation
- ✅ [`RepayLoanUseCase`](lib/features/transactions/domain/usecases/repay_loan_usecase.dart:1) - Loan repayment processing

#### 2.2 Background Task Service (100% Complete) ✅
- ✅ Create `lib/core/services/background_task_service.dart` - CREATED
- ✅ Implement daily wallet check (2 AM) - Check 3-month rule
- ✅ Implement monthly fee deduction (1st of month, 1 AM)
- ✅ Integrate with `workmanager` package
- ✅ Add idempotency checks to prevent duplicate executions
- ✅ Initialize in [`main.dart`](lib/main.dart:1) after Firebase
- ✅ Add Android permissions (WAKE_LOCK, RECEIVE_BOOT_COMPLETED, POST_NOTIFICATIONS, VIBRATE, SCHEDULE_EXACT_ALARM)
- ✅ Add iOS permissions (UIBackgroundModes, UIUserNotificationSettings)
- ✅ Integrate with `flutter_local_notifications` for admin notifications
- ✅ Register Workmanager plugin in [`MainActivity.kt`](android/app/src/main/kotlin/com/mansour/mansour_family/MainActivity.kt:1)

#### 2.3 Audit Logging System (25% Complete)
- ⬜ Create `AuditLogRepository` implementation - NOT CREATED
- ⬜ Implement audit log writer service - NOT CREATED
- ⬜ Log all admin actions (approve, reject, suspend, etc.) - NOT IMPLEMENTED
- ⬜ Create audit log viewer for admin dashboard - NOT CREATED
- ✅ [`AuditLogModel`](lib/features/admin/data/models/audit_log_model.dart:1) - Model exists

#### 2.4 Permission Service Enhancement (25% Complete)
- ⬜ Complete [`PermissionService`](lib/services/permission_service.dart:1) implementation - INCOMPLETE
- ⬜ Add granular permission checking methods - NOT IMPLEMENTED
- ⬜ Implement role hierarchy validation - NOT IMPLEMENTED
- ⬜ Add UI element visibility control helpers - NOT IMPLEMENTED

**Dependencies:**
- Requires: Phase 1 (Data models, repositories)
- Enables: Phase 3 (UI can consume business logic)

---

### Phase 3: The Interface (Dashboards, Screens, Forms) (74% Complete) 🟡

**Priority:** HIGH - User-facing features

**Status:** 🟡 IN PROGRESS (Step 3: Financial Action Screens Complete)

#### 3.0 Financial State Management (Providers) ✅ COMPLETE (100%)
- ✅ [`TransactionNotifier`](lib/features/transactions/presentation/providers/transaction_provider.dart:80) - Transaction operations with use case integration
- ✅ [`WalletNotifier`](lib/features/funds/presentation/providers/wallet_provider.dart:82) - Wallet operations with real-time stream
- ✅ [`FundNotifier`](lib/features/funds/presentation/providers/fund_provider.dart:83) - Fund management operations
- ✅ Unit tests for all notifiers (32 tests total)
- ✅ Error handling with user-friendly messages
- ✅ Provider invalidation for reactive updates

#### 3.1 Authentication Screens (REFACTORED: Phone-First with Virtual Email) 🔐 (100% Complete)
- ✅ [`SplashScreen`](lib/features/auth/presentation/screens/splash_screen.dart:1) - Premium first impression with Olive/Gold theme
  - ✅ Gradient background (Dark Olive Green to lighter Olive)
  - ✅ Animated logo with fade-in and scale-up effects
  - ✅ App name "Al-Mansour Al-Mahsiri" in Gold color
  - ✅ Tagline "Family Connectivity & Heritage"
  - ✅ Gold CircularProgressIndicator and version number
  - ✅ Navigation logic: Not Logged In → LoginScreen, Active → HomeScreen, Pending → PendingApprovalScreen, Banned → LoginScreen (with logout)
  - ✅ 2-second simulated delay for logo visibility
- ✅ [`LoginScreen`](lib/features/auth/presentation/screens/login_screen.dart:1) implementation
  - ✅ Login via Phone Number + Password (Phone-First)
  - ✅ Virtual email strategy: `[phone]@almansour.local`
  - ✅ Numeric keyboard for phone input
  - ✅ Loading states and error handling
  - ✅ Local Jordanian phone format validation (079/077/078 + 7 digits = 10 digits total)
- ✅ [`RegisterScreen`](lib/features/auth/presentation/screens/register_screen.dart:1)
  - ✅ Required inputs: Name, Phone Number, Password
  - ✅ Optional email field (for password recovery later)
  - ✅ Phone number validation (Local Jordanian format: 079/077/078)
  - ✅ Password strength validation (min 6 chars)
  - ✅ Whitelist check before registration
  - ✅ Quadruple Name Validation (First, Father, Grandfather, Family)
- ✅ [`PendingApprovalScreen`](lib/features/auth/presentation/screens/pending_approval_screen.dart:1)
  - ✅ Welcome message with user name
  - ✅ Pending approval status display
  - ✅ Refresh status button
  - ✅ Logout option
- ✅ [`AdminUserApprovalScreen`](lib/features/admin/presentation/screens/admin_user_approval_screen.dart:1)
  - ✅ List of pending users to verify
  - ✅ Approve/Reject actions with confirmation
  - ✅ View user details before approval
- ✅ Phone Whitelist Check Logic
  - ✅ Check if `phoneNumber` exists in `allowed_numbers` collection
  - ✅ If YES: Account created and set to `Active` immediately
  - ✅ If NO: Account created but set to `Pending` (requires admin approval)
- ✅ [`UserModel`](lib/features/auth/data/models/user_model.dart:1)
  - ✅ Add `accountStatus` field (Active/Pending/Suspended)
  - ✅ Add `registrationDate` field
- ✅ `allowed_numbers` Firestore collection
  - ✅ Admin-managed whitelist of approved phone numbers
  - ✅ CRUD operations for managing whitelist
  - ✅ [`WhitelistManagementScreen`](lib/features/auth/presentation/screens/whitelist_management_screen.dart:1) for Super Admin
  - ✅ [`seedSuperAdmin()`](lib/features/auth/data/repositories/auth_repository_impl.dart:369) function for bootstrapping first admin

**Phase 4 - Step 1: Whitelist Authentication Logic ✅ COMPLETE (100%)**
- ✅ [`CheckWhitelistUseCase`](lib/features/auth/domain/usecases/check_whitelist_usecase.dart:1) - Check phone number in whitelist
- ✅ [`RegisterUserUseCase`](lib/features/auth/domain/usecases/register_user_usecase.dart:1) - Register with whitelist check
- ✅ [`LoginUseCase`](lib/features/auth/domain/usecases/login_usecase.dart:1) - Login with account status validation
- ✅ [`User`](lib/features/auth/domain/entities/user.dart:1) entity with AccountStatus enum
- ✅ [`UserModel`](lib/features/auth/data/models/user_model.dart:1) for Firestore serialization
- ✅ [`AuthRepository`](lib/features/auth/domain/repositories/auth_repository.dart:1) updated with new methods
- ✅ [`AuthRepositoryImpl`](lib/features/auth/data/repositories/auth_repository_impl.dart:1) with Firestore integration
- ✅ [`PendingApprovalFailure`](lib/core/error/failures.dart:53) and [`BannedFailure`](lib/core/error/failures.dart:59) for account status errors
- ✅ Unit tests for [`RegisterUserUseCase`](test/features/auth/domain/usecases/register_user_usecase_test.dart:1)
- ✅ Unit tests for [`LoginUseCase`](test/features/auth/domain/usecases/login_usecase_test.dart:1)
- ✅ Whitelist Management Methods in [`AuthRepositoryImpl`](lib/features/auth/data/repositories/auth_repository_impl.dart:303)
  - ✅ [`addToWhitelist()`](lib/features/auth/data/repositories/auth_repository_impl.dart:304) - Add phone to whitelist
  - ✅ [`removeFromWhitelist()`](lib/features/auth/data/repositories/auth_repository_impl.dart:335) - Remove phone from whitelist
  - ✅ [`getWhitelist()`](lib/features/auth/data/repositories/auth_repository_impl.dart:345) - Get all whitelisted numbers
  - ✅ [`seedSuperAdmin()`](lib/features/auth/data/repositories/auth_repository_impl.dart:369) - Bootstrap first super admin

**Phase 4 - Step 2: Phone-First Auth UI (No OTP Strategy) ✅ COMPLETE (100%)**
- ✅ [`AuthNotifier`](lib/features/auth/presentation/providers/auth_provider.dart:75) refactored with virtual email strategy
  - ✅ `_getVirtualEmail(String phone)` helper method
  - ✅ `loginWithPhone(phone, password)` method
  - ✅ `registerWithPhone(name, phone, password, email?)` method
  - ✅ Whitelist check before registration
  - ✅ Virtual email format: `[phone]@almansour.local`
  - ✅ Whitelist management methods (addToWhitelist, removeFromWhitelist, getWhitelist, seedSuperAdmin)

**Phase 4 - Step 3: Smart Auth Flow (Uber-style) ✅ COMPLETE (100%)**
- ✅ [`checkUserExists(String phone)`](lib/features/auth/domain/repositories/auth_repository.dart:40) method in [`AuthRepository`](lib/features/auth/domain/repositories/auth_repository.dart:1) interface
  - ✅ Returns `Future<Either<Failure, bool>>` to check if user exists by phone number
- ✅ [`checkUserExists(String phone)`](lib/features/auth/data/repositories/auth_repository_impl.dart:151) implementation in [`AuthRepositoryImpl`](lib/features/auth/data/repositories/auth_repository_impl.dart:1)
  - ✅ Queries Firestore `users` collection where `phoneNumber` matches
  - ✅ Returns `true` if user exists, `false` otherwise
- ✅ [`checkUserExists(String phone)`](lib/features/auth/presentation/providers/auth_provider.dart:387) method in [`AuthNotifier`](lib/features/auth/presentation/providers/auth_provider.dart:82)
  - ✅ Sets loading state before checking
  - ✅ Returns `bool` directly for UI consumption
  - ✅ Handles errors gracefully (returns `false` on error)
  - ✅ Updates state with error message on failure
- ✅ [`LoginScreen`](lib/features/auth/presentation/screens/login_screen.dart:1) - Phone-first login UI
  - ✅ Phone number input (numeric keyboard)
  - ✅ Password input (obscure text)
  - ✅ Login button with loading state
  - ✅ "First time? Register here" action
  - ✅ Local Jordanian phone format validation (079/077/078 + 7 digits = 10 digits total)
- ✅ [`RegisterScreen`](lib/features/auth/presentation/screens/register_screen.dart:1) - Phone-first registration UI
  - ✅ Full Name input
  - ✅ Phone Number input (required)
  - ✅ Create Password input
  - ✅ Confirm Password input
  - ✅ Optional Email field
  - ✅ Validation for phone format and password length
  - ✅ Local Jordanian phone format validation (079/077/078 + 7 digits = 10 digits total)
  - ✅ Enforce Quadruple Name Validation (First, Father, Grandfather, Family - at least 4 words)
- ✅ [`PendingApprovalScreen`](lib/features/auth/presentation/screens/pending_approval_screen.dart:1) - Pending approval UI
  - ✅ Welcome message with user name
  - ✅ "Account waiting for Admin activation" message
  - ✅ Refresh Status button
  - ✅ Logout option
- ✅ [`WhitelistManagementScreen`](lib/features/auth/presentation/screens/whitelist_management_screen.dart:1) - Super Admin whitelist management UI
  - ✅ Add phone number to whitelist with optional name
  - ✅ Remove phone number from whitelist (with confirmation dialog)
  - ✅ View all whitelisted numbers with Super Admin badge
  - ✅ Refresh whitelist button
  - ✅ Local Jordanian phone format validation (079/077/078 + 7 digits = 10 digits total)
- ✅ [`HomeScreen`](lib/features/user/presentation/screens/home_screen.dart:1) - Updated to navigate to WhitelistManagementScreen for admins
  - ✅ Admin card navigates to WhitelistManagementScreen
- ✅ Unit tests for [`AuthNotifier`](test/features/auth/presentation/providers/auth_notifier_test.dart:1)
  - ✅ Verify virtual email format conversion
  - ✅ Verify whitelist check before registration
  - ✅ Verify login with phone uses virtual email
  - ✅ Verify state management (loading, success, error)

#### 3.2 User Dashboard (50% Complete)
- ✅ [`UserDashboardScreen`](lib/features/user/presentation/screens/user_dashboard_screen.dart:1) with card-based layout
- ✅ Display total balance across all funds
- ✅ Show recent transactions (last 5)
- ⬜ Show upcoming loan payments - NOT IMPLEMENTED
- ⬜ Add "Pay Now" FAB for quick payments - NOT IMPLEMENTED
- ⬜ Implement pie chart for fund distribution - NOT IMPLEMENTED

#### 3.3 Admin Dashboard ✅ COMPLETE (100%)
- ✅ [`AdminDashboardScreen`](lib/features/admin/presentation/screens/admin_dashboard_screen.dart:1) with card-based interface
- ✅ Welcome section with admin greeting
- ✅ Pending Approvals card with red counter badge
- ✅ Whitelist Management card
- ✅ Placeholder cards for future features (User Management, Financial Transactions, System Settings)
- ✅ Navigation to AdminUserApprovalScreen
- ✅ Real-time pending users count via StreamProvider
- ✅ [`AdminUserApprovalScreen`](lib/features/admin/presentation/screens/admin_user_approval_screen.dart:1) - Full implementation
  - ✅ StreamBuilder listening to Firestore `users` collection where `accountStatus == 'pending_approval'`
  - ✅ User cards with 4-part name, phone number, and registration date
  - ✅ Approve button (green) - Calls `authNotifier.approveUser(uid)`
  - ✅ Reject button (red) - Shows confirmation dialog before calling `authNotifier.rejectUser(uid)`
  - ✅ Empty state with "No pending requests" message
  - ✅ Loading and error states
  - ✅ Success/error snackbars for feedback
- ✅ [`AuthNotifier`](lib/features/auth/presentation/providers/auth_provider.dart:473) admin methods
  - ✅ `approveUser(String uid)` - Updates account status to 'active' and `isAllowed` to true
  - ✅ `rejectUser(String uid)` - Updates account status to 'banned'
  - ✅ `getPendingUsers()` - Returns Stream<List<User>> of pending users
  - ✅ `getPendingUsersCount()` - Returns Stream<int> of pending users count
- ✅ [`pendingUsersProvider`](lib/features/auth/presentation/providers/auth_provider.dart:533) - StreamProvider for pending users list
- ✅ [`pendingUsersCountProvider`](lib/features/auth/presentation/providers/auth_provider.dart:539) - StreamProvider for pending users count
- ✅ Localization keys added to [`assets/translations/ar.json`](assets/translations/ar.json:125)
  - ✅ `"admin.pending_requests_title": "طلبات العضوية الجديدة"`
  - ✅ `"admin.pending_requests": "طلبات الانتظار"`
  - ✅ `"admin.approve_confirm": "تفعيل العضو"`
  - ✅ `"admin.reject_confirm": "رفض الطلب"`
  - ✅ `"admin.no_pending": "لا توجد طلبات جديدة حالياً"`
  - ✅ `"admin.approved_msg": "تم تفعيل حساب العضو بنجاح"`

#### 3.4 Fund Management Screens (REFACTORED: Modular Funds) (100% Complete) ✅
- ✅ Fund list screen with status indicators and feature badges - CREATED
  - ✅ Clean list of cards with fund icon, name, and description
  - ✅ Brief "Creation Reason" (1 line) displayed
  - ✅ Feature badges for: canLend, hasMandatoryFee, allowDonations, requiresGuarantor, distributesProfits
  - ✅ User View: Tapping a card opens FundDetailScreen
  - ✅ Admin View: Shows "Edit" (Pencil) button on each card
  - ✅ FAB (Floating Action Button): Visible ONLY for Admins → Navigates to CreateFundScreen
  - ✅ Skeleton Loader while funds are fetching
  - ✅ "No Funds" state with nice illustration/message
  - ✅ RefreshIndicator for manual refresh
  - ✅ Error state handling
- ✅ Fund detail screen with wallet information and FundManifest display - CREATED
  - ✅ Tab-based layout: About, Rules, My Wallet
  - ✅ Display FundManifest (Reason, Goals, Resolutions)
  - ✅ Show active features from FundConfig as badges (✅/❌)
  - ✅ User wallet balance display
  - ✅ Fund total balance display
- ✅ Create Fund screen with Feature Toggles (Switches) and FundManifest fields - CREATED
  - ✅ Feature toggles: canLend, hasMonthlyFee, allowDonations, requiresGuarantor, distributesProfits
  - ✅ Documentation fields: creationReason, goals, resolutions
  - ✅ Stepper UI with 3 steps: Basic Info, Configuration, Manifest
  - ✅ Icon picker for fund selection
  - ✅ Validation for at least one goal
- ✅ Fund settings screen for admins to modify FundConfig and FundManifest - CREATED
  - ✅ Pre-filled form with existing fund data
  - ✅ 3-step Stepper UI: Basic Info, Configuration, Manifest
  - ✅ Allows modifying FundConfig (Rules): canLend, hasMandatoryFee, allowDonations, requiresGuarantor, distributesProfits
  - ✅ Allows modifying FundManifest (Goals): creationReason, goals, resolutions
  - ✅ Triggers fundNotifier.updateFund() which calls FundRepository.updateFund
  - ✅ Full validation (at least one goal required)
  - ✅ Success/error snackbars for feedback
  - ✅ Dynamic goal/resolution management (add/remove)
- ⬜ Payment proof upload screen - NOT CREATED
- ⬜ Transaction history screen with filters - NOT CREATED

#### 3.5 User Management Screens (0% Complete)
- ⬜ User list screen with search and filters - NOT CREATED
- ⬜ User profile screen (view/edit) - NOT CREATED
- ⬜ User creation screen (admin only) - NOT CREATED
- ⬜ QR code generation and display - NOT CREATED

#### 3.6 Transaction Screens (67% Complete)
- ✅ [`PaymentScreen`](lib/features/transactions/presentation/screens/payment_screen.dart:1) - Payment form with transaction type selection, amount input, and proof image placeholder
- ✅ [`LoanRequestScreen`](lib/features/transactions/presentation/screens/loan_request_screen.dart:1) - Loan request form with fund selection, amount input, and reason field with eligibility validation
- ✅ [`AdminTransactionListScreen`](lib/features/admin/presentation/screens/admin_transaction_list_screen.dart:1) - Admin transaction list with filtering tabs (Pending/Approved/Rejected)
- ✅ [`AdminTransactionDetailScreen`](lib/features/admin/presentation/screens/admin_transaction_detail_screen.dart:1) - Transaction detail with proof viewer and approve/reject actions
- ✅ [`TransactionActionDialog`](lib/features/admin/presentation/widgets/transaction_action_dialog.dart:1) - Rejection reason dialog for admin actions
- ⬜ Expense distribution screen (admin) - NOT CREATED

**Dependencies:**
- Requires: Phase 2 (Business logic use cases)
- Enables: Phase 4 (Community features can be added)

---

### Phase 4: The Community (Family Tree, Events, Polls) (10% Complete) 🔴

**Priority:** MEDIUM - Social features

**Status:** 🔴 NOT STARTED (Models exist, screens missing)

#### 4.1 Family Tree Visualization (0% Complete)
- ⬜ `FamilyTreeScreen` using `graphview` package - NOT CREATED
- ⬜ Implement recursive tree building from parentId relationships - NOT IMPLEMENTED
- ⬜ Add clickable nodes showing user profile modal - NOT IMPLEMENTED
- ⬜ Implement zoom and pan gestures - NOT IMPLEMENTED
- ⬜ Add generational level indicators - NOT IMPLEMENTED
- ⬜ Optimize for 100+ nodes performance - NOT IMPLEMENTED

#### 4.2 Community Screens (0% Complete)
- ⬜ Events list screen with date filters - NOT CREATED
- ⬜ Event detail screen with attendee list - NOT CREATED
- ⬜ Polls list screen with active status - NOT CREATED
- ⬜ Poll voting screen - NOT CREATED
- ⬜ Announcements wall with media support - NOT CREATED
- ⬜ Heritage content viewer - NOT CREATED
- ✅ [`EventModel`](lib/features/community/data/models/event_model.dart:1) - Model exists
- ✅ [`PollModel`](lib/features/community/data/models/poll_model.dart:1) - Model exists
- ✅ [`AnnouncementModel`](lib/features/community/data/models/announcement_model.dart:1) - Model exists
- ✅ [`HeritageModel`](lib/features/community/data/models/heritage_model.dart:1) - Model exists
- ✅ [`CommunityRepository`](lib/features/community/domain/repositories/community_repository.dart:1) - Interface exists
- ✅ [`CommunityRepositoryImpl`](lib/features/community/data/repositories/community_repository_impl.dart:1) - Implementation exists
- ✅ [`CommunityProvider`](lib/features/community/presentation/providers/community_provider.dart:1) - Provider exists

#### 4.3 Competency Directory (0% Complete)
- ⬜ `DirectoryScreen` with searchable professional list - NOT CREATED
- ⬜ Filter users where `professionalProfile.isPublic == true` - NOT IMPLEMENTED
- ⬜ Categorize by job type - NOT IMPLEMENTED
- ⬜ Add direct call/WhatsApp buttons - NOT IMPLEMENTED
- ⬜ Inject native ads every 8 items - NOT IMPLEMENTED

#### 4.4 QR Attendance System (0% Complete)
- ⬜ `QRScannerWidget` using `mobile_scanner` package - NOT CREATED
- ⬜ Implement QR code validation against Firestore - NOT IMPLEMENTED
- ⬜ Add UID to event.attendees array - NOT IMPLEMENTED
- ⬜ Show success animation - NOT IMPLEMENTED
- ⬜ Add offline queue for poor connectivity - NOT IMPLEMENTED

#### 4.5 Blood Bank Feature (0% Complete)
- ⬜ Blood donation request screen - NOT CREATED
- ⬜ Blood type matching algorithm - NOT IMPLEMENTED
- ⬜ Donor contact integration with WhatsApp - NOT IMPLEMENTED
- ⬜ Emergency notification system - NOT IMPLEMENTED

**Dependencies:**
- Requires: Phase 3 (Base UI components)
- Enables: Phase 5 (Monetization can be integrated)

---

### Phase 5: Polish (Ads, Testing, Security) (15% Complete) 🔴

**Priority:** MEDIUM - Final touches and optimization

**Status:** 🔴 NOT STARTED (Skeleton services exist)

#### 5.1 AdMob Integration (20% Complete)
- ⬜ Complete [`AdManagerService`](lib/services/ad_manager_service.dart:1) implementation - INCOMPLETE
- ⬜ Implement App Open Ad (4-hour intervals) - NOT IMPLEMENTED
- ⬜ Create custom Native Ad widget with Olive/Gold theme - NOT CREATED
- ⬜ Implement Interstitial Ad frequency capping (5 min) - NOT IMPLEMENTED
- ⬜ Implement Rewarded Video Ad tracking - NOT IMPLEMENTED
- ⬜ Add "Support the App" button in Settings - NOT CREATED
- ✅ [`AdManagerService`](lib/services/ad_manager_service.dart:1) - Skeleton exists
- ✅ [`IAdManagerService`](lib/services/i_ad_manager_service.dart:1) - Interface exists
- ✅ `google_mobile_ads` package in [`pubspec.yaml`](pubspec.yaml:45)

#### 5.2 Testing Suite (30% Complete)
- ⬜ Unit tests for all use cases - PARTIAL (Auth, Funds, Transactions tested)
- ⬜ Widget tests for all screens - PARTIAL (Auth screens tested)
- ⬜ Integration tests for critical flows - NOT CREATED
  - ⬜ Payment flow (upload → approve → balance update)
  - ⬜ RBAC flow (permission checks)
  - ⬜ Offline flow (queue → sync)
- ⬜ Manual testing checklist completion - NOT DONE
- ✅ Unit tests for Auth use cases (Login, Register)
- ✅ Unit tests for Transaction use cases (Process, Approve, Reject, RequestLoan, RepayLoan, DeductMonthlyFee, CheckLoanEligibility)
- ✅ Unit tests for Fund use cases
- ✅ Unit tests for Providers (AuthNotifier, TransactionNotifier, WalletNotifier, FundNotifier)
- ✅ Widget tests for Auth screens (Login, Register, Splash, ForgotPassword)

#### 5.3 Security Hardening (0% Complete)
- ⬜ Implement secure storage for sensitive data - NOT IMPLEMENTED
- ⬜ Add certificate pinning for API calls - NOT IMPLEMENTED
- ⬜ Implement rate limiting for admin actions - NOT IMPLEMENTED
- ⬜ Add input sanitization for all forms - NOT IMPLEMENTED
- ⬜ Implement session timeout - NOT IMPLEMENTED

#### 5.4 Performance Optimization (0% Complete)
- ⬜ Implement image caching and optimization - NOT IMPLEMENTED
- ⬜ Add lazy loading for long lists - NOT IMPLEMENTED
- ⬜ Optimize Firestore queries with indexes - NOT IMPLEMENTED
- ⬜ Implement pagination for large datasets - NOT IMPLEMENTED
- ⬜ Add analytics tracking - NOT IMPLEMENTED

#### 5.5 Documentation & Deployment (0% Complete)
- ⬜ Complete API documentation - NOT DONE
- ⬜ Create user guide (Arabic/English) - NOT DONE
- ⬜ Prepare Firebase App Distribution - NOT DONE
- ⬜ Create test accounts for each role - NOT DONE
- ⬜ Deploy to production - NOT DONE

**Dependencies:**
- Requires: All previous phases
- Final phase before production launch

---

### Phase 6: RBAC & Security (20% Complete) 🔴

**Priority:** HIGH - Critical for system security and admin management

**Status:** 🔴 NOT STARTED (Model exists, implementation incomplete)

#### 6.1 Role-Based Access Control Implementation (50% Complete)
- ⬜ Complete [`AccessControlModel`](lib/features/user/data/models/access_control_model.dart:1) implementation - INCOMPLETE
- ⬜ Define all permission flags (can_approve_loans, can_delete_users, etc.) - NOT IMPLEMENTED
- ⬜ Implement role hierarchy (Super Admin > Admin > User) - NOT IMPLEMENTED
- ⬜ Add permission validation middleware - NOT IMPLEMENTED
- ✅ [`AccessControlModel`](lib/features/user/data/models/access_control_model.dart:1) - Model exists

#### 6.2 Permission Management UI (0% Complete)
- ⬜ `RoleManagementScreen` (Super Admin only) - NOT CREATED
- ⬜ List all users with their current roles - NOT IMPLEMENTED
- ⬜ Add role assignment interface - NOT IMPLEMENTED
- ⬜ Implement permission toggle switches - NOT IMPLEMENTED

#### 6.3 Audit Logging System (25% Complete)
- ✅ [`AuditLogModel`](lib/features/admin/data/models/audit_log_model.dart:1) for tracking admin actions - Model exists
- ⬜ Implement audit log repository - NOT CREATED
- ⬜ Add audit log viewer screen - NOT CREATED
- ⬜ Export audit logs to CSV/PDF - NOT IMPLEMENTED

#### 6.4 Dynamic Role Delegation UI (0% Complete)
- ⬜ `RoleDelegationScreen` (Super Admin only) - NOT CREATED
- ⬜ List all available permissions with toggle switches - NOT IMPLEMENTED
- ⬜ Implement logic to update `AccessControlModel` for specific Admin - NOT IMPLEMENTED
- ⬜ Add audit log entry for permission changes - NOT IMPLEMENTED
- ⬜ Add confirmation dialog before applying changes - NOT IMPLEMENTED
- ⬜ Implement permission change history view - NOT IMPLEMENTED

**Dependencies:**
- Requires: Phase 2 (Permission Service)
- Requires: Phase 3 (Admin Dashboard)
- Enables: Secure admin operations and granular access control

---

### Phase 8: Proxy Voting (Social Inclusivity) (0% Complete) 🔴

**Priority:** HIGH - Enable family elders to participate in decisions

**Status:** 🔴 NOT STARTED (No proxy-related code found)

#### 8.1 User Model Updates (0% Complete)
- ⬜ Update [`UserModel`](lib/features/auth/data/models/user_model.dart:1) - NOT UPDATED
  - ⬜ Add `isOfflineUser` (bool): Flag for elders who don't use the app
  - ⬜ Add `proxyUserId` (String?): ID of user who can vote on behalf of this user
  - ⬜ Add `proxyForUserIds` (List<String>): List of users this user can vote for

#### 8.2 Proxy Assignment System (0% Complete)
- ⬜ `ProxyAssignmentScreen` (Admin only) - NOT CREATED
  - ⬜ List all offline users (elders)
  - ⬜ Assign a trusted relative as proxy for each elder
  - ⬜ View current proxy assignments
  - ⬜ Remove proxy assignments when needed
- ⬜ Implement proxy validation logic - NOT IMPLEMENTED
  - ⬜ Ensure one user cannot be proxy for too many elders
  - ⬜ Prevent circular proxy assignments
  - ⬜ Add audit log for proxy changes

#### 8.3 Voting UI Enhancement (0% Complete)
- ⬜ Update [`PollVotingScreen`](lib/features/community/presentation/screens/poll_voting_screen.dart:1) - NOT CREATED
  - ⬜ Display two voting options when user has proxy assignments:
    1. "Vote as Yourself" (default)
    2. "Vote as [Elder Name]" (visual indicator required)
  - ⬜ Show proxy badge/indicator when voting on behalf of someone
  - ⬜ Display list of elders user can vote for
- ⬜ Update [`PollDetailScreen`](lib/features/community/presentation/screens/poll_detail_screen.dart:1) - NOT CREATED
  - ⬜ Show proxy votes with clear indication
  - ⬜ Display "Voted by [Proxy Name] on behalf of [Elder Name]"
  - ⬜ Color-code proxy votes for visual distinction

#### 8.4 Vote Model Updates (0% Complete)
- ⬜ Update [`VoteModel`](lib/features/community/data/models/vote_model.dart:1) - NOT CREATED
  - ⬜ Add `votedByUserId` (String): ID of user who actually cast the vote
  - ⬜ Add `onBehalfOfUserId` (String?): ID of user being voted for (null if voting for self)
- ⬜ Update [`PollRepository`](lib/features/community/domain/repositories/poll_repository.dart:1) - NOT UPDATED
  - ⬜ Support proxy vote creation
  - ⬜ Query votes by proxy relationship
  - ⬜ Audit trail for proxy votes

#### 8.5 Audit & Reporting (0% Complete)
- ⬜ Create proxy vote audit log - NOT CREATED
  - ⬜ Track all proxy voting actions
  - ⬜ Log timestamp, proxy user, elder user, and poll details
- ⬜ `ProxyVoteReportScreen` (Admin only) - NOT CREATED
  - ⬜ View all proxy votes across all polls
  - ⬜ Filter by proxy user or elder user
  - ⬜ Export proxy vote history to CSV/PDF

**Dependencies:**
- Requires: Phase 4 (Community/Polls feature)
- Requires: Phase 6 (RBAC for admin-only screens)
- Enables: Full family participation in decisions

---

## 🕵️‍♂️ Gap Analysis Summary

### Critical Missing Features (Blockers)
1. **Transaction Processing Logic** - Core financial operations not implemented
2. **Payment Approval Workflow** - Admin cannot approve/reject payments
3. **Monthly Fee Automation** - No automated deduction system
4. **Wallet Suspension Logic** - 3-month rule not enforced
5. **Authentication Flow** - Users cannot log in
6. **User Dashboard** - No way to view balances or transactions
7. **Admin Dashboard** - No way to manage the system

### Nice-to-Have Features
1. **Family Tree Visualization** - Can be added after core features
2. **Blood Bank** - Optional feature, not critical for ERP
3. **Heritage Content** - Nice-to-have social feature
4. **Advanced Analytics** - Basic charts sufficient for MVP
5. **Push Notifications** - In-app notifications work for now

### Hidden Dependencies Identified
1. **UI → Domain:** Cannot build dashboards without use cases
2. **Ads → UI:** Cannot inject ads without list screens
3. **Automation → Repositories:** Background tasks need repository methods
4. **RBAC → UI:** Cannot hide/show elements without permission service
5. **Sync → Offline:** Offline queue needs all CRUD operations

---

## 🚀 Immediate Action Plan

### Single Most Important Task to Start RIGHT NOW:

**Implement `ProcessTransactionUseCase`** in [`lib/features/transactions/domain/usecases/`](lib/features/transactions/domain/usecases/)

**Why This is Critical:**
1. This is the core financial operation that powers all transactions
2. All other financial use cases depend on this foundation
3. Without it, users cannot make payments or admins cannot approve them
4. It's the first step in the critical path to a functional ERP

**What It Should Do:**
- Validate transaction data (amount, fund, user)
- Check user permissions and wallet status
- Create transaction record in Firestore
- Update wallet balance atomically
- Send notifications to relevant parties
- Handle errors gracefully with proper failure types

**Next Steps After This:**
1. Implement `ApprovePaymentUseCase` and `RejectPaymentUseCase`
2. Build the payment proof upload screen
3. Create the admin approval dashboard
4. Test the complete payment flow

---

## 📊 Progress Tracking

| Phase | Status | Completion | Priority |
|-------|--------|------------|----------|
| Phase 1: Foundation | ✅ Complete | 100% | CRITICAL |
| Phase 2: The Engine | 🟡 In Progress | 54% | CRITICAL |
| Phase 3: The Interface | 🟡 In Progress | 48% | HIGH |
| Phase 4: The Community | 🔴 Not Started | 10% | MEDIUM |
| Phase 5: Polish | 🔴 Not Started | 15% | MEDIUM |
| Phase 6: RBAC & Security | 🔴 Not Started | 20% | HIGH |
| Phase 8: Proxy Voting | 🔴 Not Started | 0% | HIGH |

**Overall Project Progress: 42% Complete**

---

## 🔄 Clean Architecture Enforcement

### Layer Dependencies (Bottom-Up)
```
Presentation Layer (UI)
    ↓ depends on
Domain Layer (Business Logic)
    ↓ depends on
Data Layer (Repositories, Models)
    ↓ depends on
External Services (Firebase, Hive, etc.)
```

### Implementation Order
1. **Data Layer First:** Models, repositories, datasources
2. **Domain Layer Second:** Entities, use cases, repository interfaces
3. **Presentation Layer Last:** Screens, widgets, providers

**Current Status:** ✅ Data layer complete, 🟡 Domain layer partial, 🔴 Presentation layer pending

---

## 📝 Verification Plan

### Automated Tests
**Unit Tests:**
- `flutter test test/features/transactions/domain/usecases/process_transaction_test.dart`
- `flutter test test/services/permission_service_test.dart`

**Widget Tests:**
- `flutter test test/features/user/presentation/screens/user_dashboard_screen_test.dart`

**Integration Tests:**
- `flutter test integration_test/payment_flow_test.dart`
- `flutter test integration_test/rbac_test.dart`

### Manual Verification
**Financial Accuracy:**
- Create test fund with 3 test users
- Upload payment proofs
- Verify wallet balances update correctly
- Test expense splitting math
- Verify 3-month suspension triggers

**RBAC Testing:**
- Create users with different roles
- Verify UI elements hide/show correctly
- Test permission denials
- Verify audit logs capture actions

**AdMob Display:**
- Use test ad units during development
- Verify App Open Ad shows on startup
- Check Native Ad styling matches theme
- Confirm Interstitial frequency capping works

**Localization:**
- Switch between Arabic/English
- Verify RTL layout in Arabic
- Check number formatting
- Test with Arabic keyboard input

**Offline Mode:**
- Disable network
- Verify Hive cache serves data
- Test offline queue for transactions
- Confirm sync on reconnection

**Family Tree:**
- Create multi-generational test data
- Verify tree renders correctly
- Test node interactions
- Check performance with 100+ nodes

### User Acceptance Testing
- Deploy to Firebase App Distribution
- Provide test accounts for each role
- Collect feedback on UI/UX
- Verify Arabic translations with native speakers
- Test on various Android devices (different screen sizes)

---

**Last Updated:** 2026-02-11
**Next Review:** After Phase 2 completion (Background Task Service & Audit Logging)

---

## 📝 Recent Changes

### 2026-02-11
- ✅ **Comprehensive Project Audit & Master Plan Update** - Complete audit of codebase vs plan
  - ✅ Verified all Phase 1 deliverables (100% complete)
  - ✅ Audited Phase 2: Financial Logic (54% complete - 15/28 items)
  - ✅ Audited Phase 3: Interface Screens (48% complete)
  - ✅ Audited Phase 4: Community Features (10% complete - models exist, screens missing)
  - ✅ Audited Phase 5: Polish (15% complete - skeleton services exist)
  - ✅ Audited Phase 6: RBAC & Security (20% complete - model exists)
  - ✅ Audited Phase 8: Proxy Voting (0% complete - no proxy code found)
  - ✅ Updated all phase headers with accurate completion percentages
  - ✅ Replaced `[x]` with `✅` for completed items
  - ✅ Marked incomplete items with `⬜`
  - ✅ Added "Current Status Summary" at top of file
  - ✅ Updated overall project progress to 42%
  - ✅ Updated last modified date to 2026-02-11

### 2026-02-10
- ✅ **Implemented Admin Approval Workflow & Dashboard Badge** - Complete admin user approval system
  - ✅ [`AdminUserApprovalScreen`](lib/features/admin/presentation/screens/admin_user_approval_screen.dart:1) - Full approval UI with pending users list
  - ✅ User cards displaying 4-part name, phone number, and registration date
  - ✅ Approve button with success snackbar notification
  - ✅ Reject button with confirmation dialog
  - ✅ [`AdminDashboardScreen`](lib/features/admin/presentation/screens/admin_dashboard_screen.dart:1) - Admin dashboard with card-based interface
  - ✅ Real-time pending users count via [`pendingUsersCountProvider`](lib/features/auth/presentation/providers/auth_provider.dart:431)
  - ✅ Red badge counter on Pending Approvals card when count > 0
  - ✅ Navigation to AdminUserApprovalScreen from dashboard
  - ✅ [`AuthNotifier`](lib/features/auth/presentation/providers/auth_provider.dart:82) methods: [`approveUser()`](lib/features/auth/presentation/providers/auth_provider.dart:365), [`rejectUser()`](lib/features/auth/presentation/providers/auth_provider.dart:378), [`getPendingUsers()`](lib/features/auth/presentation/providers/auth_provider.dart:388), [`getPendingUsersCount()`](lib/features/auth/presentation/providers/auth_provider.dart:404)
  - ✅ Added English translations for admin section in [`en.json`](assets/translations/en.json:92)
  - ✅ Phase 4 - Step 3: Admin Approval Screen complete
- ✅ **Enforce Quadruple Name Validation** - Added validation for full quadruple name (First, Father, Grandfather, Family) in [`RegisterScreen`](lib/features/auth/presentation/screens/register_screen.dart:1)
  - Added [`_isValidQuadrupleName()`](lib/features/auth/presentation/screens/register_screen.dart:64) method to validate at least 4 words separated by spaces
  - Updated [`_register()`](lib/features/auth/presentation/screens/register_screen.dart:64) method to check quadruple name before registration
  - Added error message `validation.name_quadruple` to [`ar.json`](assets/translations/ar.json:78) and [`en.json`](assets/translations/en.json:54)
  - Added hint text `auth.name_quadruple_hint` to [`ar.json`](assets/translations/ar.json:48) and [`en.json`](assets/translations/en.json:40)
- 🔄 **Strategic Master Plan Refactor** - Major architectural shifts:
  - Authentication: Replaced OTP with Whitelist Strategy (cost-efficiency)
  - Modular Funds: Added FundConfig and FundManifest (flexibility)
  - Proxy Voting: New Phase 8 for social inclusivity (elders participation)
  - Updated Phase 2, 3.1, 3.4, and added Phase 8
  - Added comprehensive Refactor Log section

### 2026-02-09
- ✅ Implemented [`ProcessTransactionUseCase`](lib/features/transactions/domain/usecases/process_transaction_usecase.dart:1) with validation logic
- ✅ Updated [`TransactionRepositoryImpl`](lib/features/transactions/data/repositories/transaction_repository_impl.dart:1) to use Firestore Transactions for atomic balance updates
- ✅ Added comprehensive unit tests for [`ProcessTransactionUseCase`](test/features/transactions/domain/usecases/process_transaction_usecase_test.dart:1)
- ✅ All 10 tests passing, including negative amount validation
- ✅ Implemented [`ApproveTransactionUseCase`](lib/features/transactions/domain/usecases/approve_transaction_usecase.dart:1) with validation and atomic balance updates
- ✅ Implemented [`RejectTransactionUseCase`](lib/features/transactions/domain/usecases/reject_transaction_usecase.dart:1) with validation and no balance changes
- ✅ Added comprehensive unit tests for [`ApproveTransactionUseCase`](test/features/transactions/domain/usecases/approve_transaction_usecase_test.dart:1) (10 tests)
- ✅ Added comprehensive unit tests for [`RejectTransactionUseCase`](test/features/transactions/domain/usecases/reject_transaction_usecase_test.dart:1) (14 tests)
- ✅ Phase 2 - Step 2: Approval Workflow Logic complete
- ✅ Implemented [`DeductMonthlyFeeUseCase`](lib/features/transactions/domain/usecases/deduct_monthly_fee_usecase.dart:1) - Automated monthly fee deduction with atomic balance updates
- ✅ Updated [`CheckLoanEligibilityUseCase`](lib/features/transactions/domain/usecases/check_loan_eligibility_usecase.dart:1) - Dynamic loan eligibility rule validation (reads from Fund configuration)
- ✅ Updated [`FundModel`](lib/features/funds/data/models/fund_model.dart:1) - Added `loanEligibilityMonths` field (default: 3)
- ✅ Updated [`TransactionRepository`](lib/features/transactions/domain/repositories/transaction_repository.dart:1) - Added `createSystemTransaction` and `getLastPayments` methods
- ✅ Updated [`TransactionRepositoryImpl`](lib/features/transactions/data/repositories/transaction_repository_impl.dart:1) - Implemented `createSystemTransaction` with atomic balance updates and `getLastPayments` with filtering
- ✅ Added comprehensive unit tests for [`DeductMonthlyFeeUseCase`](test/features/transactions/domain/usecases/deduct_monthly_fee_usecase_test.dart:1) (8 tests)
- ✅ Added comprehensive unit tests for [`CheckLoanEligibilityUseCase`](test/features/transactions/domain/usecases/check_loan_eligibility_usecase_test.dart:1) (15 tests covering default and custom rules)
- ✅ Phase 2 - Step 3: Automation & Dynamic Eligibility Rules complete
- ✅ Implemented [`RequestLoanUseCase`](lib/features/transactions/domain/usecases/request_loan_usecase.dart:1) - Loan request creation with eligibility validation
- ✅ Implemented [`RepayLoanUseCase`](lib/features/transactions/domain/usecases/repay_loan_usecase.dart:1) - Loan repayment with atomic balance/debt updates
- ✅ Updated [`WalletModel`](lib/features/funds/data/models/wallet_model.dart:1) - Added `loanDebt` field (default: 0.0)
- ✅ Updated [`TransactionModel`](lib/features/transactions/data/models/transaction_model.dart:1) - Added `loanRequest` transaction type
- ✅ Updated [`TransactionRepositoryImpl`](lib/features/transactions/data/repositories/transaction_repository_impl.dart:1) - Loan approval logic: increases both walletBalance and loanDebt atomically
- ✅ Updated [`TransactionRepositoryImpl`](lib/features/transactions/data/repositories/transaction_repository_impl.dart:1) - Loan repayment logic: decreases both walletBalance and loanDebt atomically
- ✅ Added comprehensive unit tests for [`RequestLoanUseCase`](test/features/transactions/domain/usecases/request_loan_usecase_test.dart:1) (18 tests)
- ✅ Added comprehensive unit tests for [`RepayLoanUseCase`](test/features/transactions/domain/usecases/repay_loan_usecase_test.dart:1) (18 tests)
- ✅ Phase 2 - Step 4: Loan Lifecycle Logic complete

### 2026-02-09
- ✅ Implemented [`TransactionNotifier`](lib/features/transactions/presentation/providers/transaction_provider.dart:80) with use case integration
- ✅ Implemented [`WalletNotifier`](lib/features/funds/presentation/providers/wallet_provider.dart:82) with real-time wallet stream
- ✅ Implemented [`FundNotifier`](lib/features/funds/presentation/providers/fund_provider.dart:83) with fund management methods
- ✅ Added comprehensive unit tests for [`TransactionNotifier`](test/features/transactions/presentation/providers/transaction_notifier_test.dart:1) (10 tests)
- ✅ Added comprehensive unit tests for [`WalletNotifier`](test/features/funds/presentation/providers/wallet_notifier_test.dart:1) (8 tests)
- ✅ Added comprehensive unit tests for [`FundNotifier`](test/features/funds/presentation/providers/fund_notifier_test.dart:1) (14 tests)
- ✅ Phase 3 - Step 1: Financial State Management (Providers) complete
- ✅ Implemented [`BalanceCard`](lib/features/transactions/presentation/widgets/balance_card.dart:1) widget - Displays current balance and loan debt with Gold/Olive gradient theme
- ✅ Implemented [`TransactionTile`](lib/features/transactions/presentation/widgets/transaction_tile.dart:1) widget - Displays transactions with appropriate icons, colors, and status badges
- ✅ Implemented [`UserDashboardScreen`](lib/features/user/presentation/screens/user_dashboard_screen.dart:1) - Complete dashboard with balance card, quick actions, and recent transactions
- ✅ Added RefreshIndicator for pull-to-refresh functionality
- ✅ Integrated with WalletProvider and TransactionProvider for real-time updates
- ✅ Implemented [`PaymentScreen`](lib/features/transactions/presentation/screens/payment_screen.dart:1) - Payment form with transaction type dropdown, amount validation, proof image placeholder, and submission logic
- ✅ Implemented [`LoanRequestScreen`](lib/features/transactions/presentation/screens/loan_request_screen.dart:1) - Loan request form with fund selection, amount validation, reason field, and automatic eligibility checking
- ✅ Updated [`UserDashboardScreen`](lib/features/user/presentation/screens/user_dashboard_screen.dart:1) - Added navigation to PaymentScreen and LoanRequestScreen from quick action buttons
- ✅ Phase 3 - Step 3: Financial Action Screens (Forms) complete
- ✅ Added temporary mock user ID for visualization purposes
- ✅ Phase 3 - Step 2: Financial UI Components & Dashboard complete

---

## 🔄 Refactor Log

### 2026-02-10: Strategic Master Plan Refactor

**Overview:** Major architectural shifts to accommodate client requirements for cost-efficiency, flexibility, and social inclusivity.

#### 1. Authentication Refactor: Whitelist Strategy 🔐
**Reason:** Eliminate Firebase Phone Auth (OTP costs) and implement controlled admin verification.

**Changes:**
- **Removed:** OTP verification screens and logic
- **Added:** Phone Whitelist Check system
  - Users register with: Name, Phone, Email, Password
  - System checks if `phoneNumber` exists in `allowed_numbers` collection
  - If YES: Account created and set to `Active` immediately
  - If NO: Account created but set to `Pending` (requires admin approval)
- **New Screens:**
  - `RegistrationScreen`: Standard registration form
  - `AdminUserApprovalScreen`: Admin interface to approve/reject pending users
  - Updated `LoginScreen`: Login via Phone OR Email + Password
- **Data Model Updates:**
  - `UserModel`: Added `accountStatus` field (Active/Pending/Suspended)
  - `UserModel`: Added `registrationDate` field
- **New Firestore Collection:**
  - `allowed_numbers`: Admin-managed whitelist of approved phone numbers

**Impact:** Reduces operational costs (no OTP fees) while maintaining security through admin-controlled access.

#### 2. Modular Funds Refactor 📦
**Reason:** Funds should be flexible containers with togglable features rather than fixed types.

**Changes:**
- **Removed:** `FundType` enum from [`FundModel`](lib/features/funds/data/models/fund_model.dart:1)
- **Added `FundConfig` object:**
  - `canLend` (bool): Toggle for loan functionality
  - `hasMonthlyFee` (bool): Toggle for monthly fee deduction
  - `allowDonations` (bool): Toggle for donation acceptance
  - `requiresGuarantor` (bool): Toggle for guarantor requirement on loans
  - `distributesProfits` (bool): Toggle for profit distribution
- **Added `FundManifest` object:**
  - `creationReason` (String): Why this fund exists
  - `goals` (List<String>): Objectives of the fund
  - `resolutions` (List<String>): Decisions or bylaws specific to this fund
- **UI Updates:**
  - `CreateFundScreen`: Feature toggles (Switches) and documentation fields
  - `FundDetailScreen`: Display FundManifest and active features
  - `FundSettingsScreen`: Admin interface to modify FundConfig and FundManifest

**Impact:** Provides maximum flexibility for fund configuration without code changes. Each fund can have unique features and documentation.

#### 3. Proxy Voting Feature (New Phase 8) 🗳️
**Reason:** Enable family elders (offline users) to participate in decisions via trusted relatives.

**Changes:**
- **New Phase 8: Proxy Voting (Social Inclusivity)**
- **User Model Updates:**
  - `isOfflineUser` (bool): Flag for elders who don't use the app
  - `proxyUserId` (String?): ID of user who can vote on behalf of this user
  - `proxyForUserIds` (List<String>): List of users this user can vote for
- **New Screens:**
  - `ProxyAssignmentScreen` (Admin only): Assign trusted relatives as proxies for elders
  - Updated `PollVotingScreen`: Two voting options - "Vote as Yourself" or "Vote as [Elder Name]"
  - Updated `PollDetailScreen`: Display proxy votes with clear indication
  - `ProxyVoteReportScreen` (Admin only): Audit trail for all proxy votes
- **Vote Model Updates:**
  - `VoteModel`: Added `votedByUserId` and `onBehalfOfUserId` fields
- **Audit & Reporting:**
  - Proxy vote audit log tracking all proxy voting actions
  - Export proxy vote history to CSV/PDF

**Impact:** Ensures full family participation in decisions, including elders who may not be tech-savvy, while maintaining auditability and transparency.

**Affected Phases:**
- Phase 2: Added Section 2.0 (Modular Funds Architecture)
- Phase 3: Updated Section 3.1 (Authentication) and 3.4 (Fund Management)
- Phase 8: New phase added (Proxy Voting)
- Progress Tracking: Updated to include Phase 8

**Next Steps:**
1. Implement Phone Whitelist Check logic in registration flow
2. Update FundModel with FundConfig and FundManifest
3. Create Proxy Assignment UI for admins
4. Update voting screens to support proxy voting

---

### 2026-02-10: Register Screen UI Fixes & Refactor 🎨

**Overview:** Fixed UI bugs and refactored Register Screen for better user experience with 4-part name fields and local Jordan phone format.

#### 1. UI Bug Fixes 🐛
**Issues Fixed:**
- **Email Field Label:** Changed from "Phone Number (Optional)" to "Email Address (Optional)"
- **Missing Translations:** Added all missing translation keys for register screen
- **Full Name Label:** Updated to use `auth.full_name_quadruple` to remind users of 4-name rule
- **Button Label:** Changed to use `auth.register_button` instead of `auth.register`

#### 2. Translation Keys Added 📝
**Arabic (ar.json):**
- `auth.full_name_quadruple`: "الاسم الرباعي (الاسم، الأب، الجد، العائلة)"
- `auth.email_optional_hint`: "البريد الإلكتروني (اختياري)"
- `auth.confirm_password_label`: "تأكيد كلمة المرور"
- `auth.confirm_password_hint`: "أعد كتابة كلمة المرور"
- `auth.register_button`: "إنشاء الحساب"
- `auth.phone_label`: "رقم الهاتف"
- `auth.phone_hint`: "079xxxxxxx"
- `auth.first_name`: "الاسم الأول"
- `auth.father_name`: "اسم الأب"
- `auth.grand_name`: "اسم الجد"
- `auth.family_name`: "اسم العائلة"
- `validation.name_part_required`: "يرجى تعبئة جميع أجزاء الاسم"
- `validation.phone_local_error`: "يجب أن يبدأ الرقم بـ 07 ويتكون من 10 خانات"

**English (en.json):**
- `auth.full_name_quadruple`: "Full Name (4 Parts)"
- `auth.email_optional_hint`: "Email Address (Optional)"
- `auth.confirm_password_label`: "Confirm Password"
- `auth.confirm_password_hint`: "Re-enter password"
- `auth.register_button`: "Register"
- `auth.phone_label`: "Phone Number"
- `auth.phone_hint`: "079xxxxxxx"
- `auth.first_name`: "First Name"
- `auth.father_name`: "Father Name"
- `auth.grand_name`: "Grandfather Name"
- `auth.family_name`: "Family Name"
- `validation.name_part_required`: "Please fill in all name parts"
- `validation.phone_local_error`: "Phone must start with 07 and be 10 digits"

#### 3. Register Screen Refactor 🔄
**Changes:**
- **4-Part Name Fields:** Split single name field into 4 separate fields:
  - Row 1: First Name | Father Name
  - Row 2: Grandfather Name | Family Name
- **Name Validation:** All 4 fields are required and validated before submission
- **Name Concatenation:** `_getFullName()` method joins the 4 parts: `"$first $father $grand $family"`
- **Phone Field:** Updated to local Jordan format only:
  - `maxLength: 10` (no country code prefix)
  - `hintText: "079xxxxxxx"`
  - Validation: Must start with `07` and be exactly 10 digits
- **Email Field:** Fixed label to show "Email Address (Optional)"
- **Confirm Password:** Updated to use `auth.confirm_password_label` and `auth.confirm_password_hint`
- **Register Button:** Updated to use `auth.register_button`

**Impact:** Improved user experience with clearer form structure, better validation, and proper localization. No raw translation keys visible in UI.

**Files Modified:**
- [`lib/features/auth/presentation/screens/register_screen.dart`](lib/features/auth/presentation/screens/register_screen.dart:1)
- [`assets/translations/ar.json`](assets/translations/ar.json:1)
- [`assets/translations/en.json`](assets/translations/en.json:1)