// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$userRepositoryHash() => r'86d57f59ef71f6dfe25fa7337895e49f94d75fdd';

/// Provider for UserRepository instance
///
/// Copied from [userRepository].
@ProviderFor(userRepository)
final userRepositoryProvider = AutoDisposeProvider<UserRepository>.internal(
  userRepository,
  name: r'userRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$userRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef UserRepositoryRef = AutoDisposeProviderRef<UserRepository>;
String _$permissionServiceHash() => r'19b92322798ea7fd375e96ef01c7cc2626892ad5';

/// Provider for PermissionService instance
///
/// Copied from [permissionService].
@ProviderFor(permissionService)
final permissionServiceProvider =
    AutoDisposeProvider<PermissionService>.internal(
  permissionService,
  name: r'permissionServiceProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$permissionServiceHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef PermissionServiceRef = AutoDisposeProviderRef<PermissionService>;
String _$currentUserDataHash() => r'9d18c6421bd52a0e27d8c5abde8e791b7c36dbe3';

/// Provider for current user data (from Firestore)
///
/// Copied from [currentUserData].
@ProviderFor(currentUserData)
final currentUserDataProvider = AutoDisposeStreamProvider<UserModel?>.internal(
  currentUserData,
  name: r'currentUserDataProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$currentUserDataHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef CurrentUserDataRef = AutoDisposeStreamProviderRef<UserModel?>;
String _$isAdminHash() => r'8ecab549eac71ae84c30d94083a41b500dce20ee';

/// Provider to check if current user is admin
///
/// Copied from [isAdmin].
@ProviderFor(isAdmin)
final isAdminProvider = AutoDisposeProvider<bool>.internal(
  isAdmin,
  name: r'isAdminProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$isAdminHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef IsAdminRef = AutoDisposeProviderRef<bool>;
String _$isSuperAdminHash() => r'29a175135d7717dda06ad651784f55d560aa43a4';

/// Provider to check if current user is super admin
///
/// Copied from [isSuperAdmin].
@ProviderFor(isSuperAdmin)
final isSuperAdminProvider = AutoDisposeProvider<bool>.internal(
  isSuperAdmin,
  name: r'isSuperAdminProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$isSuperAdminHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef IsSuperAdminRef = AutoDisposeProviderRef<bool>;
String _$hasPermissionHash() => r'ab6a1540f586a603bf208dcc3fe3ac2251f07437';

/// Copied from Dart SDK
class _SystemHash {
  _SystemHash._();

  static int combine(int hash, int value) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + value);
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x0007ffff & hash) << 10));
    return hash ^ (hash >> 6);
  }

  static int finish(int hash) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x03ffffff & hash) << 3));
    // ignore: parameter_assignments
    hash = hash ^ (hash >> 11);
    return 0x1fffffff & (hash + ((0x00003fff & hash) << 15));
  }
}

/// Provider to check if user has specific permission
///
/// Copied from [hasPermission].
@ProviderFor(hasPermission)
const hasPermissionProvider = HasPermissionFamily();

/// Provider to check if user has specific permission
///
/// Copied from [hasPermission].
class HasPermissionFamily extends Family<bool> {
  /// Provider to check if user has specific permission
  ///
  /// Copied from [hasPermission].
  const HasPermissionFamily();

  /// Provider to check if user has specific permission
  ///
  /// Copied from [hasPermission].
  HasPermissionProvider call(
    String permission,
  ) {
    return HasPermissionProvider(
      permission,
    );
  }

  @override
  HasPermissionProvider getProviderOverride(
    covariant HasPermissionProvider provider,
  ) {
    return call(
      provider.permission,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'hasPermissionProvider';
}

/// Provider to check if user has specific permission
///
/// Copied from [hasPermission].
class HasPermissionProvider extends AutoDisposeProvider<bool> {
  /// Provider to check if user has specific permission
  ///
  /// Copied from [hasPermission].
  HasPermissionProvider(
    String permission,
  ) : this._internal(
          (ref) => hasPermission(
            ref as HasPermissionRef,
            permission,
          ),
          from: hasPermissionProvider,
          name: r'hasPermissionProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$hasPermissionHash,
          dependencies: HasPermissionFamily._dependencies,
          allTransitiveDependencies:
              HasPermissionFamily._allTransitiveDependencies,
          permission: permission,
        );

  HasPermissionProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.permission,
  }) : super.internal();

  final String permission;

  @override
  Override overrideWith(
    bool Function(HasPermissionRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: HasPermissionProvider._internal(
        (ref) => create(ref as HasPermissionRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        permission: permission,
      ),
    );
  }

  @override
  AutoDisposeProviderElement<bool> createElement() {
    return _HasPermissionProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is HasPermissionProvider && other.permission == permission;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, permission.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin HasPermissionRef on AutoDisposeProviderRef<bool> {
  /// The parameter `permission` of this provider.
  String get permission;
}

class _HasPermissionProviderElement extends AutoDisposeProviderElement<bool>
    with HasPermissionRef {
  _HasPermissionProviderElement(super.provider);

  @override
  String get permission => (origin as HasPermissionProvider).permission;
}

String _$allUsersHash() => r'd47fac05416cc17766f58a2d166befce5a28b57c';

/// Provider for all users (admin only)
///
/// Copied from [allUsers].
@ProviderFor(allUsers)
final allUsersProvider = AutoDisposeFutureProvider<List<UserModel>>.internal(
  allUsers,
  name: r'allUsersProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$allUsersHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef AllUsersRef = AutoDisposeFutureProviderRef<List<UserModel>>;
String _$publicProfessionalsHash() =>
    r'29925b02969f2de03fcbfe77b2001658c960d11f';

/// Provider for public professionals (directory)
///
/// Copied from [publicProfessionals].
@ProviderFor(publicProfessionals)
final publicProfessionalsProvider =
    AutoDisposeFutureProvider<List<UserModel>>.internal(
  publicProfessionals,
  name: r'publicProfessionalsProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$publicProfessionalsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef PublicProfessionalsRef = AutoDisposeFutureProviderRef<List<UserModel>>;
String _$donorsByBloodTypeHash() => r'6f9f55bf825ce84f711d7d63c5930f29d4750dd3';

/// Provider for blood donors by type
///
/// Copied from [donorsByBloodType].
@ProviderFor(donorsByBloodType)
const donorsByBloodTypeProvider = DonorsByBloodTypeFamily();

/// Provider for blood donors by type
///
/// Copied from [donorsByBloodType].
class DonorsByBloodTypeFamily extends Family<AsyncValue<List<UserModel>>> {
  /// Provider for blood donors by type
  ///
  /// Copied from [donorsByBloodType].
  const DonorsByBloodTypeFamily();

  /// Provider for blood donors by type
  ///
  /// Copied from [donorsByBloodType].
  DonorsByBloodTypeProvider call(
    String bloodType,
  ) {
    return DonorsByBloodTypeProvider(
      bloodType,
    );
  }

  @override
  DonorsByBloodTypeProvider getProviderOverride(
    covariant DonorsByBloodTypeProvider provider,
  ) {
    return call(
      provider.bloodType,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'donorsByBloodTypeProvider';
}

/// Provider for blood donors by type
///
/// Copied from [donorsByBloodType].
class DonorsByBloodTypeProvider
    extends AutoDisposeFutureProvider<List<UserModel>> {
  /// Provider for blood donors by type
  ///
  /// Copied from [donorsByBloodType].
  DonorsByBloodTypeProvider(
    String bloodType,
  ) : this._internal(
          (ref) => donorsByBloodType(
            ref as DonorsByBloodTypeRef,
            bloodType,
          ),
          from: donorsByBloodTypeProvider,
          name: r'donorsByBloodTypeProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$donorsByBloodTypeHash,
          dependencies: DonorsByBloodTypeFamily._dependencies,
          allTransitiveDependencies:
              DonorsByBloodTypeFamily._allTransitiveDependencies,
          bloodType: bloodType,
        );

  DonorsByBloodTypeProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.bloodType,
  }) : super.internal();

  final String bloodType;

  @override
  Override overrideWith(
    FutureOr<List<UserModel>> Function(DonorsByBloodTypeRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: DonorsByBloodTypeProvider._internal(
        (ref) => create(ref as DonorsByBloodTypeRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        bloodType: bloodType,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<List<UserModel>> createElement() {
    return _DonorsByBloodTypeProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is DonorsByBloodTypeProvider && other.bloodType == bloodType;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, bloodType.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin DonorsByBloodTypeRef on AutoDisposeFutureProviderRef<List<UserModel>> {
  /// The parameter `bloodType` of this provider.
  String get bloodType;
}

class _DonorsByBloodTypeProviderElement
    extends AutoDisposeFutureProviderElement<List<UserModel>>
    with DonorsByBloodTypeRef {
  _DonorsByBloodTypeProviderElement(super.provider);

  @override
  String get bloodType => (origin as DonorsByBloodTypeProvider).bloodType;
}

String _$userNotifierHash() => r'ac3613486a5f0272b359916cc367c2aff3cc46b8';

/// User state notifier for handling user actions
///
/// Copied from [UserNotifier].
@ProviderFor(UserNotifier)
final userNotifierProvider =
    AutoDisposeAsyncNotifierProvider<UserNotifier, void>.internal(
  UserNotifier.new,
  name: r'userNotifierProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$userNotifierHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$UserNotifier = AutoDisposeAsyncNotifier<void>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
