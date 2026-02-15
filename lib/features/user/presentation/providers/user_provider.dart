import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:mansour_family/features/user/data/models/user_model.dart';
import 'package:mansour_family/features/user/data/repositories/user_repository_impl.dart';
import 'package:mansour_family/features/user/domain/repositories/user_repository.dart';
import 'package:mansour_family/features/auth/presentation/providers/auth_provider.dart';
import 'package:mansour_family/services/permission_service.dart';

part 'user_provider.g.dart';

/// Provider for UserRepository instance
@riverpod
UserRepository userRepository(UserRepositoryRef ref) {
  return UserRepositoryImpl();
}

/// Provider for PermissionService instance
@riverpod
PermissionService permissionService(PermissionServiceRef ref) {
  return PermissionService();
}

/// Provider for current user data (from Firestore)
@riverpod
Stream<UserModel?> currentUserData(CurrentUserDataRef ref) async* {
  final firebaseUser = ref.watch(currentUserProvider);
  
  if (firebaseUser == null) {
    yield null;
    return;
  }

  final userRepo = ref.watch(userRepositoryProvider);
  
  await for (final result in userRepo.watchUser(firebaseUser.uid)) {
    yield result.fold(
      (failure) => null,
      (user) => user,
    );
  }
}

/// Provider to check if current user is admin
@riverpod
bool isAdmin(IsAdminRef ref) {
  final userData = ref.watch(currentUserDataProvider);
  
  return userData.when(
    data: (user) {
      if (user == null) return false;
      final permissionService = ref.watch(permissionServiceProvider);
      return permissionService.isAdmin(user);
    },
    loading: () => false,
    error: (_, __) => false,
  );
}

/// Provider to check if current user is super admin
@riverpod
bool isSuperAdmin(IsSuperAdminRef ref) {
  final userData = ref.watch(currentUserDataProvider);
  
  return userData.when(
    data: (user) {
      if (user == null) return false;
      final permissionService = ref.watch(permissionServiceProvider);
      return permissionService.isSuperAdmin(user);
    },
    loading: () => false,
    error: (_, __) => false,
  );
}

/// Provider to check if user has specific permission
@riverpod
bool hasPermission(HasPermissionRef ref, String permission) {
  final userData = ref.watch(currentUserDataProvider);
  
  return userData.when(
    data: (user) {
      if (user == null) return false;
      final permissionService = ref.watch(permissionServiceProvider);
      return permissionService.hasPermission(user, permission);
    },
    loading: () => false,
    error: (_, __) => false,
  );
}

/// Provider for all users (admin only)
@riverpod
Future<List<UserModel>> allUsers(AllUsersRef ref) async {
  final userRepo = ref.watch(userRepositoryProvider);
  final result = await userRepo.getAllUsers();
  
  return result.fold(
    (failure) => [],
    (users) => users,
  );
}

/// Provider for public professionals (directory)
@riverpod
Future<List<UserModel>> publicProfessionals(PublicProfessionalsRef ref) async {
  final userRepo = ref.watch(userRepositoryProvider);
  final result = await userRepo.getPublicProfessionals();
  
  return result.fold(
    (failure) => [],
    (users) => users,
  );
}

/// Provider for blood donors by type
@riverpod
Future<List<UserModel>> donorsByBloodType(
  DonorsByBloodTypeRef ref,
  String bloodType,
) async {
  final userRepo = ref.watch(userRepositoryProvider);
  final result = await userRepo.getDonorsByBloodType(bloodType);
  
  return result.fold(
    (failure) => [],
    (users) => users,
  );
}

/// User state notifier for handling user actions
@riverpod
class UserNotifier extends _$UserNotifier {
  @override
  FutureOr<void> build() {
    // Initialize - no initial state needed
  }

  /// Create new user
  Future<bool> createUser(UserModel user) async {
    state = const AsyncLoading();
    
    final userRepo = ref.read(userRepositoryProvider);
    final result = await userRepo.createUser(user);
    
    return result.fold(
      (failure) {
        state = AsyncError(failure, StackTrace.current);
        return false;
      },
      (_) {
        state = const AsyncData(null);
        return true;
      },
    );
  }

  /// Update user
  Future<bool> updateUser(UserModel user) async {
    state = const AsyncLoading();
    
    final userRepo = ref.read(userRepositoryProvider);
    final result = await userRepo.updateUser(user);
    
    return result.fold(
      (failure) {
        state = AsyncError(failure, StackTrace.current);
        return false;
      },
      (_) {
        state = const AsyncData(null);
        return true;
      },
    );
  }

  /// Update medical profile
  Future<bool> updateMedicalProfile({
    required String uid,
    required Map<String, dynamic> medicalData,
  }) async {
    state = const AsyncLoading();
    
    final userRepo = ref.read(userRepositoryProvider);
    final result = await userRepo.updateMedicalProfile(
      uid: uid,
      medicalData: medicalData,
    );
    
    return result.fold(
      (failure) {
        state = AsyncError(failure, StackTrace.current);
        return false;
      },
      (_) {
        state = const AsyncData(null);
        return true;
      },
    );
  }

  /// Search users by name
  Future<List<UserModel>> searchUsers(String query) async {
    final userRepo = ref.read(userRepositoryProvider);
    final result = await userRepo.searchUsersByName(query);
    
    return result.fold(
      (failure) => [],
      (users) => users,
    );
  }
}
