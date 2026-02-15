import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_firestore_mocks/cloud_firestore_mocks.dart';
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
import 'package:mansour_family/features/auth/presentation/screens/register_screen.dart';

@GenerateMocks([
  LoginUseCase,
  RegisterUserUseCase,
  CheckWhitelistUseCase,
  AuthRepository,
])
import 'register_screen_test.mocks.dart';

void main() {
  late MockLoginUseCase mockLoginUseCase;
  late MockRegisterUserUseCase mockRegisterUseCase;
  late MockCheckWhitelistUseCase mockCheckWhitelistUseCase;
  late MockAuthRepository mockAuthRepository;
  late MockAuthNotifier mockAuthNotifier;
  late MockFirestoreInstance mockFirestore;

  setUp(() {
    mockLoginUseCase = MockLoginUseCase();
    mockRegisterUseCase = MockRegisterUserUseCase();
    mockCheckWhitelistUseCase = MockCheckWhitelistUseCase();
    mockAuthRepository = MockAuthRepository();
    mockFirestore = MockFirestoreInstance();
    mockAuthNotifier = MockAuthNotifier(
      loginUseCase: mockLoginUseCase,
      registerUseCase: mockRegisterUseCase,
      checkWhitelistUseCase: mockCheckWhitelistUseCase,
      authRepository: mockAuthRepository,
      firestore: mockFirestore,
    );
  });

  testWidgets('Verify 4 Name Fields exist (First, Father, Grand, Family)',
      (WidgetTester tester) async {
    // Arrange
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authNotifierProvider.overrideWith((ref) => mockAuthNotifier),
        ],
        child: const MaterialApp(
          home: RegisterScreen(),
        ),
      ),
    );

    // Wait for animations
    await tester.pumpAndSettle();

    // Assert - Find all 4 name fields
    expect(find.text('First Name'), findsOneWidget);
    expect(find.text('Father Name'), findsOneWidget);
    expect(find.text('Grandfather Name'), findsOneWidget);
    expect(find.text('Family Name'), findsOneWidget);
  });

  testWidgets('Leave one name field empty -> Tap Register -> Verify Validation Error',
      (WidgetTester tester) async {
    // Arrange
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authNotifierProvider.overrideWith((ref) => mockAuthNotifier),
        ],
        child: const MaterialApp(
          home: RegisterScreen(),
        ),
      ),
    );

    // Wait for animations
    await tester.pumpAndSettle();

    // Act - Enter only 3 name fields (leave one empty)
    final firstNameField = find.widgetWithText(TextField, 'First Name');
    await tester.enterText(firstNameField, 'John');

    final fatherNameField = find.widgetWithText(TextField, 'Father Name');
    await tester.enterText(fatherNameField, 'Doe');

    final grandfatherNameField =
        find.widgetWithText(TextField, 'Grandfather Name');
    await tester.enterText(grandfatherNameField, 'Smith');

    // Leave Family Name empty

    // Act - Enter phone and password
    final phoneField = find.widgetWithText(TextField, 'Phone Number *');
    await tester.enterText(phoneField, '0791234567');

    final passwordField = find.widgetWithText(TextField, 'Password');
    await tester.enterText(passwordField, 'password123');

    final confirmPasswordField =
        find.widgetWithText(TextField, 'Confirm Password');
    await tester.enterText(confirmPasswordField, 'password123');

    // Act - Tap register button
    final registerButton = find.text('Create Account');
    await tester.tap(registerButton);
    await tester.pumpAndSettle();

    // Assert - Verify validation error appears
    expect(find.text('All name parts are required'), findsOneWidget);
  });

  testWidgets(
      'Enter valid data -> Tap Register -> Verify register() is called with concatenated Full Name',
      (WidgetTester tester) async {
    // Arrange
    final testUser = User(
      uid: 'test-uid',
      email: '0791234567@almansour.local',
      phoneNumber: '0791234567',
      displayName: 'John Doe Smith Johnson',
      accountStatus: AccountStatus.active,
      createdAt: DateTime(2024, 1, 1),
      updatedAt: DateTime(2024, 1, 1),
    );

    when(mockAuthNotifier.registerWithPhone(
      name: 'John Doe Smith Johnson',
      phone: '0791234567',
      password: 'password123',
      email: null,
    )).thenAnswer((_) async => Right(testUser));

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authNotifierProvider.overrideWith((ref) => mockAuthNotifier),
        ],
        child: const MaterialApp(
          home: RegisterScreen(),
        ),
      ),
    );

    // Wait for animations
    await tester.pumpAndSettle();

    // Act - Enter all 4 name fields
    final firstNameField = find.widgetWithText(TextField, 'First Name');
    await tester.enterText(firstNameField, 'John');

    final fatherNameField = find.widgetWithText(TextField, 'Father Name');
    await tester.enterText(fatherNameField, 'Doe');

    final grandfatherNameField =
        find.widgetWithText(TextField, 'Grandfather Name');
    await tester.enterText(grandfatherNameField, 'Smith');

    final familyNameField = find.widgetWithText(TextField, 'Family Name');
    await tester.enterText(familyNameField, 'Johnson');

    // Act - Enter phone and password
    final phoneField = find.widgetWithText(TextField, 'Phone Number *');
    await tester.enterText(phoneField, '0791234567');

    final passwordField = find.widgetWithText(TextField, 'Password');
    await tester.enterText(passwordField, 'password123');

    final confirmPasswordField =
        find.widgetWithText(TextField, 'Confirm Password');
    await tester.enterText(confirmPasswordField, 'password123');

    // Act - Tap register button
    final registerButton = find.text('Create Account');
    await tester.tap(registerButton);
    await tester.pumpAndSettle();

    // Assert - Verify registerWithPhone was called with concatenated full name
    verify(mockAuthNotifier.registerWithPhone(
      name: 'John Doe Smith Johnson',
      phone: '0791234567',
      password: 'password123',
      email: null,
    )).called(1);
  });

  testWidgets('Password mismatch -> Tap Register -> Verify error message',
      (WidgetTester tester) async {
    // Arrange
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authNotifierProvider.overrideWith((ref) => mockAuthNotifier),
        ],
        child: const MaterialApp(
          home: RegisterScreen(),
        ),
      ),
    );

    // Wait for animations
    await tester.pumpAndSettle();

    // Act - Enter all 4 name fields
    final firstNameField = find.widgetWithText(TextField, 'First Name');
    await tester.enterText(firstNameField, 'John');

    final fatherNameField = find.widgetWithText(TextField, 'Father Name');
    await tester.enterText(fatherNameField, 'Doe');

    final grandfatherNameField =
        find.widgetWithText(TextField, 'Grandfather Name');
    await tester.enterText(grandfatherNameField, 'Smith');

    final familyNameField = find.widgetWithText(TextField, 'Family Name');
    await tester.enterText(familyNameField, 'Johnson');

    // Act - Enter phone and password
    final phoneField = find.widgetWithText(TextField, 'Phone Number *');
    await tester.enterText(phoneField, '0791234567');

    final passwordField = find.widgetWithText(TextField, 'Password');
    await tester.enterText(passwordField, 'password123');

    final confirmPasswordField =
        find.widgetWithText(TextField, 'Confirm Password');
    await tester.enterText(confirmPasswordField, 'password456'); // Different password

    // Act - Tap register button
    final registerButton = find.text('Create Account');
    await tester.tap(registerButton);
    await tester.pumpAndSettle();

    // Assert - Verify password mismatch error
    expect(find.text('Passwords do not match'), findsOneWidget);
  });

  testWidgets('Password too short -> Tap Register -> Verify error message',
      (WidgetTester tester) async {
    // Arrange
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authNotifierProvider.overrideWith((ref) => mockAuthNotifier),
        ],
        child: const MaterialApp(
          home: RegisterScreen(),
        ),
      ),
    );

    // Wait for animations
    await tester.pumpAndSettle();

    // Act - Enter all 4 name fields
    final firstNameField = find.widgetWithText(TextField, 'First Name');
    await tester.enterText(firstNameField, 'John');

    final fatherNameField = find.widgetWithText(TextField, 'Father Name');
    await tester.enterText(fatherNameField, 'Doe');

    final grandfatherNameField =
        find.widgetWithText(TextField, 'Grandfather Name');
    await tester.enterText(grandfatherNameField, 'Smith');

    final familyNameField = find.widgetWithText(TextField, 'Family Name');
    await tester.enterText(familyNameField, 'Johnson');

    // Act - Enter phone and short password
    final phoneField = find.widgetWithText(TextField, 'Phone Number *');
    await tester.enterText(phoneField, '0791234567');

    final passwordField = find.widgetWithText(TextField, 'Password');
    await tester.enterText(passwordField, '12345'); // Too short

    final confirmPasswordField =
        find.widgetWithText(TextField, 'Confirm Password');
    await tester.enterText(confirmPasswordField, '12345');

    // Act - Tap register button
    final registerButton = find.text('Create Account');
    await tester.tap(registerButton);
    await tester.pumpAndSettle();

    // Assert - Verify password too short error
    expect(find.text('Password must be at least 6 characters'), findsOneWidget);
  });

  testWidgets('Invalid phone format -> Tap Register -> Verify error message',
      (WidgetTester tester) async {
    // Arrange
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authNotifierProvider.overrideWith((ref) => mockAuthNotifier),
        ],
        child: const MaterialApp(
          home: RegisterScreen(),
        ),
      ),
    );

    // Wait for animations
    await tester.pumpAndSettle();

    // Act - Enter all 4 name fields
    final firstNameField = find.widgetWithText(TextField, 'First Name');
    await tester.enterText(firstNameField, 'John');

    final fatherNameField = find.widgetWithText(TextField, 'Father Name');
    await tester.enterText(fatherNameField, 'Doe');

    final grandfatherNameField =
        find.widgetWithText(TextField, 'Grandfather Name');
    await tester.enterText(grandfatherNameField, 'Smith');

    final familyNameField = find.widgetWithText(TextField, 'Family Name');
    await tester.enterText(familyNameField, 'Johnson');

    // Act - Enter invalid phone and password
    final phoneField = find.widgetWithText(TextField, 'Phone Number *');
    await tester.enterText(phoneField, '0512345678'); // Invalid prefix

    final passwordField = find.widgetWithText(TextField, 'Password');
    await tester.enterText(passwordField, 'password123');

    final confirmPasswordField =
        find.widgetWithText(TextField, 'Confirm Password');
    await tester.enterText(confirmPasswordField, 'password123');

    // Act - Tap register button
    final registerButton = find.text('Create Account');
    await tester.tap(registerButton);
    await tester.pumpAndSettle();

    // Assert - Verify invalid phone error
    expect(find.text('Please enter a valid Jordanian phone number'),
        findsOneWidget);
  });

  testWidgets('Empty fields -> Tap Register -> Verify error message',
      (WidgetTester tester) async {
    // Arrange
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authNotifierProvider.overrideWith((ref) => mockAuthNotifier),
        ],
        child: const MaterialApp(
          home: RegisterScreen(),
        ),
      ),
    );

    // Wait for animations
    await tester.pumpAndSettle();

    // Act - Tap register button without entering any data
    final registerButton = find.text('Create Account');
    await tester.tap(registerButton);
    await tester.pumpAndSettle();

    // Assert - Verify error message appears
    expect(find.text('All name parts are required'), findsOneWidget);
  });

  testWidgets('Verify phone number field exists',
      (WidgetTester tester) async {
    // Arrange
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authNotifierProvider.overrideWith((ref) => mockAuthNotifier),
        ],
        child: const MaterialApp(
          home: RegisterScreen(),
        ),
      ),
    );

    // Wait for animations
    await tester.pumpAndSettle();

    // Assert - Find phone number field
    expect(find.text('Phone Number *'), findsOneWidget);
    expect(find.text('07xxxxxxxx'), findsOneWidget);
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
          home: RegisterScreen(),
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

  testWidgets('Verify confirm password visibility toggle works',
      (WidgetTester tester) async {
    // Arrange
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authNotifierProvider.overrideWith((ref) => mockAuthNotifier),
        ],
        child: const MaterialApp(
          home: RegisterScreen(),
        ),
      ),
    );

    // Wait for animations
    await tester.pumpAndSettle();

    // Act - Find confirm password visibility toggle button
    // There should be 2 visibility toggles (password and confirm password)
    final visibilityToggles = find.byIcon(Icons.visibility_outlined);
    expect(visibilityToggles, findsNWidgets(2));

    // Act - Tap second toggle (confirm password)
    await tester.tap(visibilityToggles.at(1));
    await tester.pumpAndSettle();

    // Assert - Verify one icon changed to visibility_off
    expect(find.byIcon(Icons.visibility_off_outlined), findsOneWidget);
  });

  testWidgets('Register failure shows error snackbar',
      (WidgetTester tester) async {
    // Arrange
    const failure = ValidationFailure('Phone not whitelisted');

    when(mockAuthNotifier.registerWithPhone(
      name: any<String>(named: 'name'),
      phone: any<String>(named: 'phone'),
      password: any<String>(named: 'password'),
      email: any<String>(named: 'email'),
    )).thenAnswer((_) async => Left(failure));

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authNotifierProvider.overrideWith((ref) => mockAuthNotifier),
        ],
        child: const MaterialApp(
          home: RegisterScreen(),
        ),
      ),
    );

    // Wait for animations
    await tester.pumpAndSettle();

    // Act - Enter all 4 name fields
    final firstNameField = find.widgetWithText(TextField, 'First Name');
    await tester.enterText(firstNameField, 'John');

    final fatherNameField = find.widgetWithText(TextField, 'Father Name');
    await tester.enterText(fatherNameField, 'Doe');

    final grandfatherNameField =
        find.widgetWithText(TextField, 'Grandfather Name');
    await tester.enterText(grandfatherNameField, 'Smith');

    final familyNameField = find.widgetWithText(TextField, 'Family Name');
    await tester.enterText(familyNameField, 'Johnson');

    // Act - Enter phone and password
    final phoneField = find.widgetWithText(TextField, 'Phone Number *');
    await tester.enterText(phoneField, '0791234567');

    final passwordField = find.widgetWithText(TextField, 'Password');
    await tester.enterText(passwordField, 'password123');

    final confirmPasswordField =
        find.widgetWithText(TextField, 'Confirm Password');
    await tester.enterText(confirmPasswordField, 'password123');

    // Act - Tap register button
    final registerButton = find.text('Create Account');
    await tester.tap(registerButton);
    await tester.pumpAndSettle();

    // Assert - Verify error snackbar appears
    expect(find.text('Phone not whitelisted'), findsOneWidget);
  });

  testWidgets('Register with pending approval navigates to pending screen',
      (WidgetTester tester) async {
    // Arrange
    final testUser = User(
      uid: 'test-uid',
      email: '0791234567@almansour.local',
      phoneNumber: '0791234567',
      displayName: 'John Doe Smith Johnson',
      accountStatus: AccountStatus.pendingApproval,
      createdAt: DateTime(2024, 1, 1),
      updatedAt: DateTime(2024, 1, 1),
    );

    when(mockAuthNotifier.registerWithPhone(
      name: 'John Doe Smith Johnson',
      phone: '0791234567',
      password: 'password123',
      email: null,
    )).thenAnswer((_) async => Right(testUser));

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authNotifierProvider.overrideWith((ref) => mockAuthNotifier),
        ],
        child: const MaterialApp(
          home: RegisterScreen(),
        ),
      ),
    );

    // Wait for animations
    await tester.pumpAndSettle();

    // Act - Enter all 4 name fields
    final firstNameField = find.widgetWithText(TextField, 'First Name');
    await tester.enterText(firstNameField, 'John');

    final fatherNameField = find.widgetWithText(TextField, 'Father Name');
    await tester.enterText(fatherNameField, 'Doe');

    final grandfatherNameField =
        find.widgetWithText(TextField, 'Grandfather Name');
    await tester.enterText(grandfatherNameField, 'Smith');

    final familyNameField = find.widgetWithText(TextField, 'Family Name');
    await tester.enterText(familyNameField, 'Johnson');

    // Act - Enter phone and password
    final phoneField = find.widgetWithText(TextField, 'Phone Number *');
    await tester.enterText(phoneField, '0791234567');

    final passwordField = find.widgetWithText(TextField, 'Password');
    await tester.enterText(passwordField, 'password123');

    final confirmPasswordField =
        find.widgetWithText(TextField, 'Confirm Password');
    await tester.enterText(confirmPasswordField, 'password123');

    // Act - Tap register button
    final registerButton = find.text('Create Account');
    await tester.tap(registerButton);
    await tester.pumpAndSettle();

    // Assert - Verify registerWithPhone was called
    verify(mockAuthNotifier.registerWithPhone(
      name: 'John Doe Smith Johnson',
      phone: '0791234567',
      password: 'password123',
      email: null,
    )).called(1);
  });
}

// Mock classes for testing
class MockAuthNotifier extends AuthNotifier {
  MockAuthNotifier({
    required LoginUseCase loginUseCase,
    required RegisterUserUseCase registerUseCase,
    required CheckWhitelistUseCase checkWhitelistUseCase,
    required AuthRepository authRepository,
  }) : super(
          loginUseCase: loginUseCase,
          registerUseCase: registerUseCase,
          checkWhitelistUseCase: checkWhitelistUseCase,
          authRepository: authRepository,
        );
}
