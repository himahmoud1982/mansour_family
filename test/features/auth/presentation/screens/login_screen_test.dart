import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:mansour_family/core/error/failures.dart';
import 'package:mansour_family/features/auth/domain/entities/user.dart';
import 'package:mansour_family/features/auth/domain/repositories/auth_repository.dart';
import 'package:mansour_family/features/auth/domain/usecases/check_whitelist_usecase.dart';
import 'package:mansour_family/features/auth/domain/usecases/login_usecase.dart';
import 'package:mansour_family/features/auth/domain/usecases/register_user_usecase.dart';
import 'package:mansour_family/features/auth/presentation/providers/auth_provider.dart';
import 'package:mansour_family/features/auth/presentation/screens/login_screen.dart';

@GenerateMocks([
  LoginUseCase,
  RegisterUserUseCase,
  CheckWhitelistUseCase,
  AuthRepository,
])
import 'login_screen_test.mocks.dart';

void main() {
  late MockLoginUseCase mockLoginUseCase;
  late MockRegisterUserUseCase mockRegisterUseCase;
  late MockCheckWhitelistUseCase mockCheckWhitelistUseCase;
  late MockAuthRepository mockAuthRepository;
  late MockAuthNotifier mockAuthNotifier;
  late FakeFirebaseFirestore mockFirestore;

  setUp(() {
    mockLoginUseCase = MockLoginUseCase();
    mockRegisterUseCase = MockRegisterUserUseCase();
    mockCheckWhitelistUseCase = MockCheckWhitelistUseCase();
    mockAuthRepository = MockAuthRepository();
    mockFirestore = FakeFirebaseFirestore();
    mockAuthNotifier = MockAuthNotifier(
      loginUseCase: mockLoginUseCase,
      registerUseCase: mockRegisterUseCase,
      checkWhitelistUseCase: mockCheckWhitelistUseCase,
      authRepository: mockAuthRepository,
      firestore: mockFirestore,
    );
  });

  testWidgets('Find "Phone Number" and "Password" fields',
      (WidgetTester tester) async {
    // Arrange
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authNotifierProvider.overrideWith((ref) => mockAuthNotifier),
        ],
        child: const MaterialApp(
          home: LoginScreen(),
        ),
      ),
    );

    // Wait for animations
    await tester.pumpAndSettle();

    // Assert - Find phone number field
    expect(find.text('Phone Number'), findsOneWidget);
    expect(find.text('07xxxxxxxx'), findsOneWidget);

    // Assert - Find password field
    expect(find.text('Password'), findsOneWidget);
    expect(find.text('Enter your password'), findsOneWidget);
  });

  testWidgets(
      'Enter invalid phone (123) -> Tap Login -> Verify "Error Message" appears',
      (WidgetTester tester) async {
    // Arrange
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authNotifierProvider.overrideWith((ref) => mockAuthNotifier),
        ],
        child: const MaterialApp(
          home: LoginScreen(),
        ),
      ),
    );

    // Wait for animations
    await tester.pumpAndSettle();

    // Act - Enter invalid phone number
    final phoneField = find.widgetWithText(TextField, 'Phone Number');
    await tester.enterText(phoneField, '123');

    // Act - Enter password
    final passwordField = find.widgetWithText(TextField, 'Password');
    await tester.enterText(passwordField, 'password123');

    // Act - Tap login button
    final loginButton = find.text('Login');
    await tester.tap(loginButton);
    await tester.pumpAndSettle();

    // Assert - Verify error message appears
    // The validation happens in the UI layer, so we should see an error
    expect(find.text('Please fill in all fields'), findsOneWidget);
  });

  testWidgets(
      'Enter valid phone (0791234567) & Password -> Tap Login -> Verify login() method is called in Notifier',
      (WidgetTester tester) async {
    // Arrange
    final testUser = User(
      uid: 'test-uid',
      email: '0791234567@almansour.local',
      phoneNumber: '0791234567',
      displayName: 'Test User',
      accountStatus: AccountStatus.active,
      createdAt: DateTime(2024, 1, 1),
      updatedAt: DateTime(2024, 1, 1),
    );

    when(mockAuthNotifier.loginWithPhone(
      phone: '0791234567',
      password: 'password123',
    )).thenAnswer((_) async => Right(testUser));

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authNotifierProvider.overrideWith((ref) => mockAuthNotifier),
        ],
        child: const MaterialApp(
          home: LoginScreen(),
        ),
      ),
    );

    // Wait for animations
    await tester.pumpAndSettle();

    // Act - Enter valid phone number
    final phoneField = find.widgetWithText(TextField, 'Phone Number');
    await tester.enterText(phoneField, '0791234567');

    // Act - Enter password
    final passwordField = find.widgetWithText(TextField, 'Password');
    await tester.enterText(passwordField, 'password123');

    // Act - Tap login button
    final loginButton = find.text('Login');
    await tester.tap(loginButton);
    await tester.pumpAndSettle();

    // Assert - Verify loginWithPhone was called
    verify(mockAuthNotifier.loginWithPhone(
      phone: '0791234567',
      password: 'password123',
    )).called(1);
  });

  testWidgets('Enter valid phone (0771234567) & Password -> Tap Login',
      (WidgetTester tester) async {
    // Arrange
    final testUser = User(
      uid: 'test-uid',
      email: '0771234567@almansour.local',
      phoneNumber: '0771234567',
      displayName: 'Test User',
      accountStatus: AccountStatus.active,
      createdAt: DateTime(2024, 1, 1),
      updatedAt: DateTime(2024, 1, 1),
    );

    when(mockAuthNotifier.loginWithPhone(
      phone: '0771234567',
      password: 'password123',
    )).thenAnswer((_) async => Right(testUser));

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authNotifierProvider.overrideWith((ref) => mockAuthNotifier),
        ],
        child: const MaterialApp(
          home: LoginScreen(),
        ),
      ),
    );

    // Wait for animations
    await tester.pumpAndSettle();

    // Act - Enter valid phone number
    final phoneField = find.widgetWithText(TextField, 'Phone Number');
    await tester.enterText(phoneField, '0771234567');

    // Act - Enter password
    final passwordField = find.widgetWithText(TextField, 'Password');
    await tester.enterText(passwordField, 'password123');

    // Act - Tap login button
    final loginButton = find.text('Login');
    await tester.tap(loginButton);
    await tester.pumpAndSettle();

    // Assert - Verify loginWithPhone was called
    verify(mockAuthNotifier.loginWithPhone(
      phone: '0771234567',
      password: 'password123',
    )).called(1);
  });

  testWidgets('Enter valid phone (0781234567) & Password -> Tap Login',
      (WidgetTester tester) async {
    // Arrange
    final testUser = User(
      uid: 'test-uid',
      email: '0781234567@almansour.local',
      phoneNumber: '0781234567',
      displayName: 'Test User',
      accountStatus: AccountStatus.active,
      createdAt: DateTime(2024, 1, 1),
      updatedAt: DateTime(2024, 1, 1),
    );

    when(mockAuthNotifier.loginWithPhone(
      phone: '0781234567',
      password: 'password123',
    )).thenAnswer((_) async => Right(testUser));

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authNotifierProvider.overrideWith((ref) => mockAuthNotifier),
        ],
        child: const MaterialApp(
          home: LoginScreen(),
        ),
      ),
    );

    // Wait for animations
    await tester.pumpAndSettle();

    // Act - Enter valid phone number
    final phoneField = find.widgetWithText(TextField, 'Phone Number');
    await tester.enterText(phoneField, '0781234567');

    // Act - Enter password
    final passwordField = find.widgetWithText(TextField, 'Password');
    await tester.enterText(passwordField, 'password123');

    // Act - Tap login button
    final loginButton = find.text('Login');
    await tester.tap(loginButton);
    await tester.pumpAndSettle();

    // Assert - Verify loginWithPhone was called
    verify(mockAuthNotifier.loginWithPhone(
      phone: '0781234567',
      password: 'password123',
    )).called(1);
  });

  testWidgets(
      'Enter invalid phone (+96279...) -> Tap Login -> Verify error message',
      (WidgetTester tester) async {
    // Arrange
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authNotifierProvider.overrideWith((ref) => mockAuthNotifier),
        ],
        child: const MaterialApp(
          home: LoginScreen(),
        ),
      ),
    );

    // Wait for animations
    await tester.pumpAndSettle();

    // Act - Enter invalid phone number (international format)
    final phoneField = find.widgetWithText(TextField, 'Phone Number');
    await tester.enterText(phoneField, '+962791234567');

    // Act - Enter password
    final passwordField = find.widgetWithText(TextField, 'Password');
    await tester.enterText(passwordField, 'password123');

    // Act - Tap login button
    final loginButton = find.text('Login');
    await tester.tap(loginButton);
    await tester.pumpAndSettle();

    // Assert - Verify error message appears
    expect(find.text('Please enter a valid Jordanian phone number (07xxxxxxxx)'),
        findsOneWidget);
  });

  testWidgets('Enter invalid phone (05...) -> Tap Login -> Verify error message',
      (WidgetTester tester) async {
    // Arrange
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authNotifierProvider.overrideWith((ref) => mockAuthNotifier),
        ],
        child: const MaterialApp(
          home: LoginScreen(),
        ),
      ),
    );

    // Wait for animations
    await tester.pumpAndSettle();

    // Act - Enter invalid phone number (wrong prefix)
    final phoneField = find.widgetWithText(TextField, 'Phone Number');
    await tester.enterText(phoneField, '0512345678');

    // Act - Enter password
    final passwordField = find.widgetWithText(TextField, 'Password');
    await tester.enterText(passwordField, 'password123');

    // Act - Tap login button
    final loginButton = find.text('Login');
    await tester.tap(loginButton);
    await tester.pumpAndSettle();

    // Assert - Verify error message appears
    expect(find.text('Please enter a valid Jordanian phone number (07xxxxxxxx)'),
        findsOneWidget);
  });

  testWidgets('Empty fields -> Tap Login -> Verify error message',
      (WidgetTester tester) async {
    // Arrange
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authNotifierProvider.overrideWith((ref) => mockAuthNotifier),
        ],
        child: const MaterialApp(
          home: LoginScreen(),
        ),
      ),
    );

    // Wait for animations
    await tester.pumpAndSettle();

    // Act - Tap login button without entering any data
    final loginButton = find.text('Login');
    await tester.tap(loginButton);
    await tester.pumpAndSettle();

    // Assert - Verify error message appears
    expect(find.text('Please fill in all fields'), findsOneWidget);
  });

  testWidgets('Verify "Forgot Password" button exists',
      (WidgetTester tester) async {
    // Arrange
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authNotifierProvider.overrideWith((ref) => mockAuthNotifier),
        ],
        child: const MaterialApp(
          home: LoginScreen(),
        ),
      ),
    );

    // Wait for animations
    await tester.pumpAndSettle();

    // Assert - Find forgot password button
    expect(find.text('Forgot Password?'), findsOneWidget);
  });

  testWidgets('Verify "Create Account" link exists',
      (WidgetTester tester) async {
    // Arrange
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authNotifierProvider.overrideWith((ref) => mockAuthNotifier),
        ],
        child: const MaterialApp(
          home: LoginScreen(),
        ),
      ),
    );

    // Wait for animations
    await tester.pumpAndSettle();

    // Assert - Find create account link
    expect(find.text("Don't have an account?"), findsOneWidget);
    expect(find.text('Create Account'), findsOneWidget);
  });

  testWidgets('Verify password visibility toggle works',
      (WidgetTester tester) async {
    // Arrange
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authNotifierProvider.overrideWith((ref) => mockAuthNotifier),
        ],
        child: const MaterialApp(
          home: LoginScreen(),
        ),
      ),
    );

    // Wait for animations
    await tester.pumpAndSettle();

    // Act - Find password visibility toggle button
    final visibilityToggle = find.byIcon(Icons.visibility_outlined);
    expect(visibilityToggle, findsOneWidget);

    // Act - Tap to toggle visibility
    await tester.tap(visibilityToggle);
    await tester.pumpAndSettle();

    // Assert - Verify icon changed to visibility_off
    expect(find.byIcon(Icons.visibility_off_outlined), findsOneWidget);
  });

  testWidgets('Login failure shows error snackbar',
      (WidgetTester tester) async {
    // Arrange
    const failure = AuthFailure('Invalid credentials');

    when(mockAuthNotifier.loginWithPhone(
      phone: '0791234567',
      password: 'wrongpassword',
    )).thenAnswer((_) async => Left(failure));

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authNotifierProvider.overrideWith((ref) => mockAuthNotifier),
        ],
        child: const MaterialApp(
          home: LoginScreen(),
        ),
      ),
    );

    // Wait for animations
    await tester.pumpAndSettle();

    // Act - Enter valid phone number
    final phoneField = find.widgetWithText(TextField, 'Phone Number');
    await tester.enterText(phoneField, '0791234567');

    // Act - Enter wrong password
    final passwordField = find.widgetWithText(TextField, 'Password');
    await tester.enterText(passwordField, 'wrongpassword');

    // Act - Tap login button
    final loginButton = find.text('Login');
    await tester.tap(loginButton);
    await tester.pumpAndSettle();

    // Assert - Verify error snackbar appears
    expect(find.text('Invalid credentials'), findsOneWidget);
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
}
