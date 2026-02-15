import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mansour_family/core/error/failures.dart';
import 'package:mansour_family/features/auth/data/models/user_model.dart';
import 'package:mansour_family/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:mansour_family/features/auth/domain/entities/user.dart';
import 'package:mansour_family/features/auth/domain/repositories/auth_repository.dart';
import 'package:mansour_family/features/auth/domain/usecases/check_whitelist_usecase.dart';
import 'package:mansour_family/features/auth/domain/usecases/login_usecase.dart';
import 'package:mansour_family/features/auth/domain/usecases/register_user_usecase.dart';

/// Provider for AuthRepository instance
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepositoryImpl();
});

/// Provider for LoginUseCase
final loginUseCaseProvider = Provider<LoginUseCase>((ref) {
  return LoginUseCase(ref.watch(authRepositoryProvider));
});

/// Provider for RegisterUserUseCase
final registerUserUseCaseProvider = Provider<RegisterUserUseCase>((ref) {
  return RegisterUserUseCase(ref.watch(authRepositoryProvider));
});

/// Provider for CheckWhitelistUseCase
final checkWhitelistUseCaseProvider = Provider<CheckWhitelistUseCase>((ref) {
  return CheckWhitelistUseCase(ref.watch(authRepositoryProvider));
});

/// Provider for current Firebase user
final authStateChangesProvider = StreamProvider<firebase_auth.User?>((ref) {
  final authRepo = ref.watch(authRepositoryProvider);
  return authRepo.authStateChanges();
});

/// Provider for current user (nullable)
final currentUserProvider = Provider<firebase_auth.User?>((ref) {
  final authState = ref.watch(authStateChangesProvider);
  return authState.value;
});

/// Provider to check if user is authenticated
final isAuthenticatedProvider = Provider<bool>((ref) {
  final user = ref.watch(currentUserProvider);
  return user != null;
});

/// Auth state class for managing authentication state
class AuthState {
  final bool isLoading;
  final User? user;
  final String? errorMessage;
  final bool isAuthenticated;

  const AuthState({
    this.isLoading = false,
    this.user,
    this.errorMessage,
    this.isAuthenticated = false,
  });

  AuthState copyWith({
    bool? isLoading,
    User? user,
    String? errorMessage,
    bool? isAuthenticated,
  }) {
    return AuthState(
      isLoading: isLoading ?? this.isLoading,
      user: user ?? this.user,
      errorMessage: errorMessage,
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
    );
  }
}

/// Auth state notifier for handling authentication actions
class AuthNotifier extends StateNotifier<AuthState> {
  final LoginUseCase _loginUseCase;
  final RegisterUserUseCase _registerUseCase;
  final CheckWhitelistUseCase _checkWhitelistUseCase;
  final AuthRepository _authRepository;
  final FirebaseFirestore _firestore;

  AuthNotifier({
    required LoginUseCase loginUseCase,
    required RegisterUserUseCase registerUseCase,
    required CheckWhitelistUseCase checkWhitelistUseCase,
    required AuthRepository authRepository,
    FirebaseFirestore? firestore,
  })  : _loginUseCase = loginUseCase,
        _registerUseCase = registerUseCase,
        _checkWhitelistUseCase = checkWhitelistUseCase,
        _authRepository = authRepository,
        _firestore = firestore ?? FirebaseFirestore.instance,
        super(const AuthState());

  /// Virtual email helper for phone-first authentication
  /// Converts phone number to virtual email format: [phone]@almansour.local
  String _getVirtualEmail(String phone) => '$phone@almansour.local';

  /// Login with email and password
  /// Returns Either<Failure, User> - Right(User) on success, Left(Failure) on error
  Future<Either<Failure, User>> login({
    required String email,
    required String password,
  }) async {
    // 1. Set Loading
    state = state.copyWith(isLoading: true, errorMessage: null);

    try {
      // 2. Execute Logic (Repository Call)
      debugPrint("DEBUG: Starting Login for $email");

      final result = await _loginUseCase(email: email, password: password);

      // 3. Handle Result
      return result.fold(
        (failure) {
          debugPrint("DEBUG: Login Failed - ${failure.message}");
          state = state.copyWith(
            isLoading: false,
            errorMessage: failure.message,
            isAuthenticated: false,
          );
          return Left(failure);
        },
        (user) {
          debugPrint("DEBUG: Login Success - User ID: ${user.uid}");
          state = state.copyWith(
            isLoading: false,
            user: user,
            errorMessage: null,
            isAuthenticated: true,
          );
          return Right(user);
        },
      );
    } catch (e, stackTrace) {
      // 4. CATCH UNEXPECTED ERRORS (The Fix)
      debugPrint("DEBUG: CRITICAL ERROR - $e");
      debugPrint("DEBUG: StackTrace - $stackTrace");
      final failure = Failure.unexpected("Unexpected Error: $e");
      state = state.copyWith(
        isLoading: false,
        errorMessage: failure.message,
        isAuthenticated: false,
      );
      return Left(failure);
    }
  }

  /// Phone-first login using virtual email strategy
  /// Converts phone number to virtual email: [phone]@almansour.local
  /// Returns Either<Failure, User> - Right(User) on success, Left(Failure) on error
  Future<Either<Failure, User>> loginWithPhone({
    required String phone,
    required String password,
  }) async {
    // 1. Set Loading
    state = state.copyWith(isLoading: true, errorMessage: null);

    try {
      // 2. Execute Logic (Repository Call)
      debugPrint("DEBUG: Starting Phone Login for $phone");

      // Convert phone to virtual email
      final virtualEmail = _getVirtualEmail(phone);

      final result = await _loginUseCase(email: virtualEmail, password: password);

      // 3. Handle Result
      return result.fold(
        (failure) {
          debugPrint("DEBUG: Phone Login Failed - ${failure.message}");
          state = state.copyWith(
            isLoading: false,
            errorMessage: failure.message,
            isAuthenticated: false,
          );
          return Left(failure);
        },
        (user) {
          debugPrint("DEBUG: Phone Login Success - User ID: ${user.uid}");
          state = state.copyWith(
            isLoading: false,
            user: user,
            errorMessage: null,
            isAuthenticated: true,
          );
          return Right(user);
        },
      );
    } catch (e, stackTrace) {
      // 4. CATCH UNEXPECTED ERRORS (The Fix)
      debugPrint("DEBUG: CRITICAL ERROR - $e");
      debugPrint("DEBUG: StackTrace - $stackTrace");
      final failure = Failure.unexpected("Unexpected Error: $e");
      state = state.copyWith(
        isLoading: false,
        errorMessage: failure.message,
        isAuthenticated: false,
      );
      return Left(failure);
    }
  }

  /// Register a new user
  /// Returns Either<Failure, User> - Right(User) on success, Left(Failure) on error
  Future<Either<Failure, User>> register({
    required String name,
    required String phone,
    required String email,
    required String password,
  }) async {
    // 1. Set Loading
    state = state.copyWith(isLoading: true, errorMessage: null);

    try {
      // 2. Execute Logic (Repository Call)
      debugPrint("DEBUG: Starting Registration for $email");

      final result = await _registerUseCase(
        email: email,
        password: password,
        phoneNumber: phone,
        displayName: name,
      );

      // 3. Handle Result
      return result.fold(
        (failure) {
          debugPrint("DEBUG: Registration Failed - ${failure.message}");
          state = state.copyWith(
            isLoading: false,
            errorMessage: failure.message,
            isAuthenticated: false,
          );
          return Left(failure);
        },
        (user) {
          debugPrint("DEBUG: Registration Success - User ID: ${user.uid}");
          state = state.copyWith(
            isLoading: false,
            user: user,
            errorMessage: null,
            isAuthenticated: user.isAllowed,
          );
          return Right(user);
        },
      );
    } catch (e, stackTrace) {
      // 4. CATCH UNEXPECTED ERRORS (The Fix)
      debugPrint("DEBUG: CRITICAL ERROR - $e");
      debugPrint("DEBUG: StackTrace - $stackTrace");
      final failure = Failure.unexpected("Unexpected Error: $e");
      state = state.copyWith(
        isLoading: false,
        errorMessage: failure.message,
        isAuthenticated: false,
      );
      return Left(failure);
    }
  }

  /// Phone-first registration using virtual email strategy
  /// Step 1: Check if phone is whitelisted
  /// Step 2: Create Firebase Auth account with virtual email: [phone]@almansour.local
  /// Step 3: Save UserModel to Firestore with real phone number
  /// Returns Either<Failure, User> - Right(User) on success, Left(Failure) on error
  Future<Either<Failure, User>> registerWithPhone({
    required String name,
    required String phone,
    required String password,
    String? email,
  }) async {
    // 1. Set Loading
    state = state.copyWith(isLoading: true, errorMessage: null);

    try {
      // 2. Execute Logic (Repository Call)
      debugPrint("DEBUG: Starting Registration for $phone");

      // Step 1: Check if phone number is whitelisted
      final whitelistResult = await _checkWhitelistUseCase(phone);

      return await whitelistResult.fold(
        (failure) {
          debugPrint("DEBUG: Whitelist Check Failed - ${failure.message}");
          state = state.copyWith(
            isLoading: false,
            errorMessage: failure.message,
            isAuthenticated: false,
          );
          return Left(failure);
        },
        (isWhitelisted) async {
          debugPrint("DEBUG: Phone whitelisted, proceeding with registration");

          // Step 2: Convert phone to virtual email for Firebase Auth
          final virtualEmail = _getVirtualEmail(phone);

          // Step 3: Register with virtual email
          final result = await _registerUseCase(
            email: virtualEmail,
            password: password,
            phoneNumber: phone,
            displayName: name,
          );

          // 3. Handle Result
          return result.fold(
            (failure) {
              debugPrint("DEBUG: Registration Failed - ${failure.message}");
              state = state.copyWith(
                isLoading: false,
                errorMessage: failure.message,
                isAuthenticated: false,
              );
              return Left(failure);
            },
            (user) {
              debugPrint("DEBUG: Registration Success - User ID: ${user.uid}");
              state = state.copyWith(
                isLoading: false,
                user: user,
                errorMessage: null,
                isAuthenticated: user.isAllowed,
              );
              return Right(user);
            },
          );
        },
      );
    } catch (e, stackTrace) {
      // 4. CATCH UNEXPECTED ERRORS (The Fix)
      debugPrint("DEBUG: CRITICAL ERROR - $e");
      debugPrint("DEBUG: StackTrace - $stackTrace");
      final failure = Failure.unexpected("Unexpected Error: $e");
      state = state.copyWith(
        isLoading: false,
        errorMessage: failure.message,
        isAuthenticated: false,
      );
      return Left(failure);
    }
  }

  /// Logout the current user
  /// Returns Either<Failure, void> - Right(void) on success, Left(Failure) on error
  Future<Either<Failure, void>> logout() async {
    state = state.copyWith(isLoading: true);

    final result = await _authRepository.signOut();

    result.fold(
      (failure) {
        state = state.copyWith(
          isLoading: false,
          errorMessage: failure.message,
        );
      },
      (_) {
        state = const AuthState(
          isLoading: false,
          user: null,
          errorMessage: null,
          isAuthenticated: false,
        );
      },
    );

    return result;
  }

  /// Clear error message
  void clearError() {
    state = state.copyWith(errorMessage: null);
  }

  // ==================== SMART AUTH METHODS ====================

  /// Check if a user exists by phone number (Refresh)
  /// Used for Smart Auth flow to determine if user should login or register
  /// Returns true if user exists, false otherwise
  Future<bool> isUserRegistered(String phone) async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    
    final result = await _authRepository.checkUserExists(phone);
    
    return result.fold(
      (failure) {
        state = state.copyWith(
          isLoading: false,
          errorMessage: failure.message,
        );
        return false; // Assume false on error or handle gracefully
      },
      (exists) {
        state = state.copyWith(isLoading: false);
        return exists;
      },
    );
  }

  // ==================== WHITELIST MANAGEMENT METHODS ====================

  /// Add a phone number to the whitelist (Super Admin only)
  Future<Either<Failure, void>> addToWhitelist({
    required String phoneNumber,
    String? name,
    bool isSuperAdmin = false,
  }) async {
    return await _authRepository.addToWhitelist(
      phoneNumber: phoneNumber,
      name: name,
      isSuperAdmin: isSuperAdmin,
    );
  }

  /// Remove a phone number from the whitelist (Super Admin only)
  Future<Either<Failure, void>> removeFromWhitelist(String phoneNumber) async {
    return await _authRepository.removeFromWhitelist(phoneNumber);
  }

  /// Get all whitelisted phone numbers (Super Admin only)
  Future<Either<Failure, List<Map<String, dynamic>>>> getWhitelist() async {
    return await _authRepository.getWhitelist();
  }

  /// Seed the first Super Admin (development/bootstrap only)
  Future<Either<Failure, void>> seedSuperAdmin({
    required String phoneNumber,
    String name = 'System Admin',
  }) async {
    return await _authRepository.seedSuperAdmin(
      phoneNumber: phoneNumber,
      name: name,
    );
  }

  // ==================== ADMIN PASSWORD RESET METHODS ====================

  /// Reset user password (Admin only)
  /// 
  /// Parameters:
  /// - [uid]: The user ID whose password will be reset
  /// - [newPassword]: The new temporary password
  /// 
  /// Returns Either<Failure, void> - Right(void) on success, Left(Failure) on error
  Future<Either<Failure, void>> adminResetPassword({
    required String uid,
    required String newPassword,
  }) async {
    return await _authRepository.adminResetPassword(
      uid: uid,
      newPassword: newPassword,
    );
  }

  // ==================== ADMIN USER APPROVAL METHODS ====================

  /// Approve a pending user (Admin only)
  /// 
  /// Parameters:
  /// - [uid]: The user ID to approve
  /// 
  /// Returns Either<Failure, void> - Right(void) on success, Left(Failure) on error
  Future<Either<Failure, void>> approveUser(String uid) async {
    return await _authRepository.updateAccountStatus(
      uid: uid,
      status: AccountStatus.active,
    );
  }

  /// Reject a pending user (Admin only)
  /// 
  /// Parameters:
  /// - [uid]: The user ID to reject
  /// 
  /// Returns Either<Failure, void> - Right(void) on success, Left(Failure) on error
  Future<Either<Failure, void>> rejectUser(String uid) async {
    return await _authRepository.updateAccountStatus(
      uid: uid,
      status: AccountStatus.banned,
    );
  }

  /// Get stream of pending users (Admin only)
  /// 
  /// Returns a stream of users with 'pending_approval' status
  Stream<List<User>> getPendingUsers() {
    return _firestore
        .collection('users')
        .where('accountStatus', isEqualTo: 'pending_approval')
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        final userModel = UserModel.fromJson(doc.data());
        return userModel.toEntity();
      }).toList();
    });
  }

  /// Get count of pending users (Admin only)
  /// 
  /// Returns a stream of the count of pending users
  Stream<int> getPendingUsersCount() {
    return _firestore
        .collection('users')
        .where('accountStatus', isEqualTo: 'pending_approval')
        .snapshots()
        .map((snapshot) => snapshot.docs.length);
  }
}

/// Provider for AuthNotifier
final authNotifierProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier(
    loginUseCase: ref.watch(loginUseCaseProvider),
    registerUseCase: ref.watch(registerUserUseCaseProvider),
    checkWhitelistUseCase: ref.watch(checkWhitelistUseCaseProvider),
    authRepository: ref.watch(authRepositoryProvider),
    firestore: FirebaseFirestore.instance,
  );
});

/// Provider for pending users stream (Admin only)
final pendingUsersProvider = StreamProvider<List<User>>((ref) {
  final authNotifier = ref.watch(authNotifierProvider.notifier);
  return authNotifier.getPendingUsers();
});

/// Provider for pending users count stream (Admin only)
final pendingUsersCountProvider = StreamProvider<int>((ref) {
  final authNotifier = ref.watch(authNotifierProvider.notifier);
  return authNotifier.getPendingUsersCount();
});
