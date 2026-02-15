import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_firestore_mocks/cloud_firestore_mocks.dart';
import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mansour_family/features/auth/domain/entities/user.dart';
import 'package:mansour_family/features/auth/domain/repositories/auth_repository.dart';
import 'package:mansour_family/features/auth/domain/usecases/check_whitelist_usecase.dart';
import 'package:mansour_family/features/auth/domain/usecases/login_usecase.dart';
import 'package:mansour_family/features/auth/domain/usecases/register_user_usecase.dart';
import 'package:mansour_family/features/auth/presentation/providers/auth_provider.dart';
import 'package:mansour_family/features/auth/presentation/screens/login_screen.dart';
import 'package:mansour_family/features/auth/presentation/screens/pending_approval_screen.dart';
import 'package:mansour_family/features/auth/presentation/screens/splash_screen.dart';
import 'package:mansour_family/features/user/presentation/screens/home_screen.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

@GenerateMocks([
  LoginUseCase,
  RegisterUserUseCase,
  CheckWhitelistUseCase,
  AuthRepository,
])
import 'splash_screen_test.mocks.dart';

void main() {
  late MockFirestoreInstance mockFirestore;

  setUp(() {
    mockFirestore = MockFirestoreInstance();
  });

  group('SplashScreen Widget Tests', () {
    testWidgets('Verify "Family Logo" is displayed',
        (WidgetTester tester) async {
      // Arrange
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            authNotifierProvider.overrideWith((ref) => MockAuthNotifier()),
            currentUserProvider.overrideWith((ref) => null),
          ],
          child: const MaterialApp(
            home: SplashScreen(),
          ),
        ),
      );

      // Wait for animations
      await tester.pumpAndSettle();

      // Assert - Find logo image
      expect(find.byType(Image), findsOneWidget);
    });

    testWidgets(
        'Mock authStatus as unauthenticated -> Verify navigation pushes LoginScreen',
        (WidgetTester tester) async {
      // Arrange
      final mockAuthNotifier = MockAuthNotifier();

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            authNotifierProvider.overrideWith((ref) => mockAuthNotifier),
            currentUserProvider.overrideWith((ref) => null),
          ],
          child: const MaterialApp(
            home: SplashScreen(),
          ),
        ),
      );

      // Wait for initial animations
      await tester.pump(const Duration(milliseconds: 100));

      // Wait for 2-second delay and navigation
      await tester.pump(const Duration(seconds: 2));
      await tester.pumpAndSettle();

      // Assert - Verify LoginScreen is pushed
      expect(find.byType(LoginScreen), findsOneWidget);
    });

    testWidgets(
        'Mock authStatus as authenticated -> Verify navigation pushes HomeScreen',
        (WidgetTester tester) async {
      // Arrange
      final mockLoginUseCase = MockLoginUseCase();
      final mockRegisterUseCase = MockRegisterUserUseCase();
      final mockCheckWhitelistUseCase = MockCheckWhitelistUseCase();
      final mockAuthRepository = MockAuthRepository();
      final mockAuthNotifier = MockAuthNotifier(
        loginUseCase: mockLoginUseCase,
        registerUseCase: mockRegisterUseCase,
        checkWhitelistUseCase: mockCheckWhitelistUseCase,
        authRepository: mockAuthRepository,
      );
      final mockUser = MockFirebaseUser();

      // Create a test user
      final testUser = User(
        uid: 'test-uid',
        email: 'test@almansour.local',
        phoneNumber: '0791234567',
        displayName: 'Test User',
        accountStatus: AccountStatus.active,
        createdAt: DateTime(2024, 1, 1),
        updatedAt: DateTime(2024, 1, 1),
      );

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            authNotifierProvider.overrideWith((ref) => mockAuthNotifier),
            currentUserProvider.overrideWith((ref) => mockUser),
          ],
          child: const MaterialApp(
            home: SplashScreen(),
          ),
        ),
      );

      // Wait for initial animations
      await tester.pump(const Duration(milliseconds: 100));

      // Wait for 2-second delay and navigation
      await tester.pump(const Duration(seconds: 2));
      await tester.pumpAndSettle();

      // Assert - Verify HomeScreen is pushed
      expect(find.byType(HomeScreen), findsOneWidget);
    });

    testWidgets(
        'Mock authStatus as pending approval -> Verify navigation pushes PendingApprovalScreen',
        (WidgetTester tester) async {
      // Arrange
      final mockAuthNotifier = MockAuthNotifier();
      final mockUser = MockFirebaseUser();

      // Create a test user with pending approval
      final testUser = User(
        uid: 'test-uid',
        email: 'test@almansour.local',
        phoneNumber: '0791234567',
        displayName: 'Test User',
        accountStatus: AccountStatus.pendingApproval,
        createdAt: DateTime(2024, 1, 1),
        updatedAt: DateTime(2024, 1, 1),
      );

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            authNotifierProvider.overrideWith((ref) => mockAuthNotifier),
            currentUserProvider.overrideWith((ref) => mockUser),
          ],
          child: const MaterialApp(
            home: SplashScreen(),
          ),
        ),
      );

      // Wait for initial animations
      await tester.pump(const Duration(milliseconds: 100));

      // Wait for 2-second delay and navigation
      await tester.pump(const Duration(seconds: 2));
      await tester.pumpAndSettle();

      // Assert - Verify PendingApprovalScreen is pushed
      expect(find.byType(PendingApprovalScreen), findsOneWidget);
    });

    testWidgets('Verify app name "Al-Mansour Al-Mahsiri" is displayed',
        (WidgetTester tester) async {
      // Arrange
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            authNotifierProvider.overrideWith((ref) => MockAuthNotifier()),
            currentUserProvider.overrideWith((ref) => null),
          ],
          child: const MaterialApp(
            home: SplashScreen(),
          ),
        ),
      );

      // Wait for animations
      await tester.pumpAndSettle();

      // Assert - Find app name text
      expect(find.text('Al-Mansour Al-Mahsiri'), findsOneWidget);
    });

    testWidgets('Verify tagline "Family Connectivity & Heritage" is displayed',
        (WidgetTester tester) async {
      // Arrange
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            authNotifierProvider.overrideWith((ref) => MockAuthNotifier()),
            currentUserProvider.overrideWith((ref) => null),
          ],
          child: const MaterialApp(
            home: SplashScreen(),
          ),
        ),
      );

      // Wait for animations
      await tester.pumpAndSettle();

      // Assert - Find tagline text
      expect(find.text('Family Connectivity & Heritage'), findsOneWidget);
    });

    testWidgets('Verify version number "v1.0.0" is displayed',
        (WidgetTester tester) async {
      // Arrange
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            authNotifierProvider.overrideWith((ref) => MockAuthNotifier()),
            currentUserProvider.overrideWith((ref) => null),
          ],
          child: const MaterialApp(
            home: SplashScreen(),
          ),
        ),
      );

      // Wait for animations
      await tester.pumpAndSettle();

      // Assert - Find version number text
      expect(find.text('v1.0.0'), findsOneWidget);
    });

    testWidgets('Verify loading indicator is displayed',
        (WidgetTester tester) async {
      // Arrange
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            authNotifierProvider.overrideWith((ref) => MockAuthNotifier()),
            currentUserProvider.overrideWith((ref) => null),
          ],
          child: const MaterialApp(
            home: SplashScreen(),
          ),
        ),
      );

      // Wait for animations
      await tester.pumpAndSettle();

      // Assert - Find CircularProgressIndicator
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });
  });
}

// Mock classes for testing
class MockAuthNotifier extends AuthNotifier {
  MockAuthNotifier({
    required LoginUseCase loginUseCase,
    required RegisterUserUseCase registerUseCase,
    required CheckWhitelistUseCase checkWhitelistUseCase,
    required AuthRepository authRepository,
    FirebaseFirestore? firestore,
  }) : super(
          loginUseCase: loginUseCase,
          registerUseCase: registerUseCase,
          checkWhitelistUseCase: checkWhitelistUseCase,
          authRepository: authRepository,
          firestore: firestore,
        );

  @override
  AuthState get state => const AuthState();
}

class MockFirebaseUser extends Mock implements firebase_auth.User {}
