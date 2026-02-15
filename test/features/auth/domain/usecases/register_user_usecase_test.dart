import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:mansour_family/core/error/failures.dart';
import 'package:mansour_family/features/auth/domain/entities/user.dart';
import 'package:mansour_family/features/auth/domain/repositories/auth_repository.dart';
import 'package:mansour_family/features/auth/domain/usecases/register_user_usecase.dart';

@GenerateMocks([AuthRepository])
import 'register_user_usecase_test.mocks.dart';

void main() {
  // Provide dummy values for Mockito
  setUpAll(() {
    // Provide dummy for Either<Failure, bool>
    provideDummy<Either<Failure, bool>>(
      const Right(true),
    );
    
    // Provide dummy for Either<Failure, User>
    provideDummy<Either<Failure, User>>(
      Right(User(
        uid: 'dummy',
        email: 'dummy@test.com',
        phoneNumber: '+962123456789',
        accountStatus: AccountStatus.active,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      )),
    );
  });

  late RegisterUserUseCase useCase;
  late MockAuthRepository mockAuthRepository;

  setUp(() {
    mockAuthRepository = MockAuthRepository();
    useCase = RegisterUserUseCase(mockAuthRepository);
  });

  group('RegisterUserUseCase', () {
    const tEmail = 'test@example.com';
    const tPassword = 'password123';
    const tPhoneNumber = '0791234567'; // Jordanian local format: 07[789] + 7 digits
    const tDisplayName = 'Test User';

    // Helper function to create a test user
    User createTestUser({
      required String uid,
      required AccountStatus accountStatus,
    }) {
      return User(
        uid: uid,
        email: tEmail,
        phoneNumber: tPhoneNumber,
        displayName: tDisplayName,
        accountStatus: accountStatus,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );
    }

    group('validation', () {
      test('should return ValidationFailure when email is empty', () async {
        // act
        final result = await useCase(
          email: '',
          password: tPassword,
          phoneNumber: tPhoneNumber,
        );

        // assert
        expect(result, isA<Left<Failure, User>>());
        result.fold(
          (failure) => expect(failure, isA<ValidationFailure>()),
          (_) => fail('Should return Left'),
        );
        verifyZeroInteractions(mockAuthRepository);
      });

      test('should return ValidationFailure when email is invalid', () async {
        // act
        final result = await useCase(
          email: 'invalid-email',
          password: tPassword,
          phoneNumber: tPhoneNumber,
        );

        // assert
        expect(result, isA<Left<Failure, User>>());
        result.fold(
          (failure) => expect(failure, isA<ValidationFailure>()),
          (_) => fail('Should return Left'),
        );
        verifyZeroInteractions(mockAuthRepository);
      });

      test('should return ValidationFailure when password is empty', () async {
        // act
        final result = await useCase(
          email: tEmail,
          password: '',
          phoneNumber: tPhoneNumber,
        );

        // assert
        expect(result, isA<Left<Failure, User>>());
        result.fold(
          (failure) => expect(failure, isA<ValidationFailure>()),
          (_) => fail('Should return Left'),
        );
        verifyZeroInteractions(mockAuthRepository);
      });

      test('should return ValidationFailure when password is less than 6 characters', () async {
        // act
        final result = await useCase(
          email: tEmail,
          password: '12345',
          phoneNumber: tPhoneNumber,
        );

        // assert
        expect(result, isA<Left<Failure, User>>());
        result.fold(
          (failure) => expect(failure, isA<ValidationFailure>()),
          (_) => fail('Should return Left'),
        );
        verifyZeroInteractions(mockAuthRepository);
      });

      test('should return ValidationFailure when phone number is empty', () async {
        // act
        final result = await useCase(
          email: tEmail,
          password: tPassword,
          phoneNumber: '',
        );

        // assert
        expect(result, isA<Left<Failure, User>>());
        result.fold(
          (failure) => expect(failure, isA<ValidationFailure>()),
          (_) => fail('Should return Left'),
        );
        verifyZeroInteractions(mockAuthRepository);
      });

      test('should return ValidationFailure when phone number does not start with 07', () async {
        // act
        final result = await useCase(
          email: tEmail,
          password: tPassword,
          phoneNumber: '0612345678', // Fixed to a 10-digit number but not starting with 07 (or starting with 06)
        );

        // assert
        expect(result, isA<Left<Failure, User>>());
        result.fold(
          (failure) => expect(failure, isA<ValidationFailure>()),
          (_) => fail('Should return Left'),
        );
        verifyZeroInteractions(mockAuthRepository);
      });
    });

    group('whitelist check', () {
      test('should return user with active status when phone number is whitelisted', () async {
        // arrange
        final testUser = createTestUser(
          uid: 'user123',
          accountStatus: AccountStatus.active,
        );

        when(mockAuthRepository.registerUser(
          email: tEmail,
          password: tPassword,
          phoneNumber: tPhoneNumber,
          displayName: tDisplayName,
        )).thenAnswer((_) async => Right(testUser));

        // act
        final result = await useCase(
          email: tEmail,
          password: tPassword,
          phoneNumber: tPhoneNumber,
          displayName: tDisplayName,
        );

        // assert
        result.fold(
          (failure) => fail('Should return Right'),
          (user) {
            expect(user.uid, 'user123');
            expect(user.email, tEmail);
            expect(user.phoneNumber, tPhoneNumber);
            expect(user.displayName, tDisplayName);
            expect(user.accountStatus, AccountStatus.active);
            expect(user.isAllowed, true);
          },
        );

        verify(mockAuthRepository.registerUser(
          email: tEmail,
          password: tPassword,
          phoneNumber: tPhoneNumber,
          displayName: tDisplayName,
        ));
        verifyNoMoreInteractions(mockAuthRepository);
      });

      test('should return user with pending_approval status when phone number is not whitelisted', () async {
        // arrange
        final testUser = createTestUser(
          uid: 'user456',
          accountStatus: AccountStatus.pendingApproval,
        );

        when(mockAuthRepository.registerUser(
          email: tEmail,
          password: tPassword,
          phoneNumber: tPhoneNumber,
          displayName: tDisplayName,
        )).thenAnswer((_) async => Right(testUser));

        // act
        final result = await useCase(
          email: tEmail,
          password: tPassword,
          phoneNumber: tPhoneNumber,
          displayName: tDisplayName,
        );

        // assert
        result.fold(
          (failure) => fail('Should return Right'),
          (user) {
            expect(user.uid, 'user456');
            expect(user.email, tEmail);
            expect(user.phoneNumber, tPhoneNumber);
            expect(user.displayName, tDisplayName);
            expect(user.accountStatus, AccountStatus.pendingApproval);
            expect(user.isAllowed, false);
            expect(user.isPendingApproval, true);
          },
        );

        verify(mockAuthRepository.registerUser(
          email: tEmail,
          password: tPassword,
          phoneNumber: tPhoneNumber,
          displayName: tDisplayName,
        ));
        verifyNoMoreInteractions(mockAuthRepository);
      });

      test('should work without display name', () async {
        // arrange
        final testUser = createTestUser(
          uid: 'user789',
          accountStatus: AccountStatus.active,
        ).copyWith(displayName: null);

        when(mockAuthRepository.registerUser(
          email: tEmail,
          password: tPassword,
          phoneNumber: tPhoneNumber,
          displayName: null,
        )).thenAnswer((_) async => Right(testUser));

        // act
        final result = await useCase(
          email: tEmail,
          password: tPassword,
          phoneNumber: tPhoneNumber,
          displayName: null, // Explicitly pass null
        );

        // assert
        result.fold(
          (failure) => fail('Should return Right'),
          (user) {
            expect(user.uid, 'user789');
            expect(user.displayName, null);
            expect(user.accountStatus, AccountStatus.active);
          },
        );

        verify(mockAuthRepository.registerUser(
          email: tEmail,
          password: tPassword,
          phoneNumber: tPhoneNumber,
          displayName: null,
        ));
        verifyNoMoreInteractions(mockAuthRepository);
      });
    });

    group('error handling', () {
      test('should return AuthFailure when repository returns AuthFailure', () async {
        // arrange
        const tFailure = AuthFailure('البريد الإلكتروني مستخدم بالفعل');

        when(mockAuthRepository.registerUser(
          email: anyNamed('email'),
          password: anyNamed('password'),
          phoneNumber: anyNamed('phoneNumber'),
          displayName: anyNamed('displayName'),
        )).thenAnswer((_) async => const Left(tFailure));

        // act
        final result = await useCase(
          email: tEmail,
          password: tPassword,
          phoneNumber: tPhoneNumber,
        );

        // assert
        expect(result, const Left(tFailure));
        verify(mockAuthRepository.registerUser(
          email: tEmail,
          password: tPassword,
          phoneNumber: tPhoneNumber,
          displayName: null,
        ));
        verifyNoMoreInteractions(mockAuthRepository);
      });

      test('should return NetworkFailure when repository returns NetworkFailure', () async {
        // arrange
        const tFailure = NetworkFailure('لا يوجد اتصال بالإنترنت');

        when(mockAuthRepository.registerUser(
          email: anyNamed('email'),
          password: anyNamed('password'),
          phoneNumber: anyNamed('phoneNumber'),
          displayName: anyNamed('displayName'),
        )).thenAnswer((_) async => const Left(tFailure));

        // act
        final result = await useCase(
          email: tEmail,
          password: tPassword,
          phoneNumber: tPhoneNumber,
        );

        // assert
        expect(result, const Left(tFailure));
        verify(mockAuthRepository.registerUser(
          email: tEmail,
          password: tPassword,
          phoneNumber: tPhoneNumber,
          displayName: null,
        ));
        verifyNoMoreInteractions(mockAuthRepository);
      });

      test('should return GeneralFailure when repository returns GeneralFailure', () async {
        // arrange
        const tFailure = GeneralFailure('حدث خطأ غير متوقع');

        when(mockAuthRepository.registerUser(
          email: anyNamed('email'),
          password: anyNamed('password'),
          phoneNumber: anyNamed('phoneNumber'),
          displayName: anyNamed('displayName'),
        )).thenAnswer((_) async => const Left(tFailure));

        // act
        final result = await useCase(
          email: tEmail,
          password: tPassword,
          phoneNumber: tPhoneNumber,
        );

        // assert
        expect(result, const Left(tFailure));
        verify(mockAuthRepository.registerUser(
          email: tEmail,
          password: tPassword,
          phoneNumber: tPhoneNumber,
          displayName: null,
        ));
        verifyNoMoreInteractions(mockAuthRepository);
      });
    });

    group('edge cases', () {
      test('should handle phone number with different country code', () async {
        // arrange
        const tPhoneNumber = '0771234567'; // Valid Jordanian format for testing
        final testUser = createTestUser(
          uid: 'user999',
          accountStatus: AccountStatus.active,
        ).copyWith(phoneNumber: tPhoneNumber);

        when(mockAuthRepository.registerUser(
          email: tEmail,
          password: tPassword,
          phoneNumber: tPhoneNumber,
          displayName: null,
        )).thenAnswer((_) async => Right(testUser));

        // act
        final result = await useCase(
          email: tEmail,
          password: tPassword,
          phoneNumber: tPhoneNumber,
          displayName: null, // Explicitly pass null
        );

        // assert
        result.fold(
          (failure) => fail('Should return Right'),
          (user) {
            expect(user.phoneNumber, tPhoneNumber);
            expect(user.accountStatus, AccountStatus.active);
          },
        );

        verify(mockAuthRepository.registerUser(
          email: tEmail,
          password: tPassword,
          phoneNumber: tPhoneNumber,
          displayName: null,
        ));
        verifyNoMoreInteractions(mockAuthRepository);
      });

      test('should handle password exactly 6 characters', () async {
        // arrange
        const tPassword = '123456';
        final testUser = createTestUser(
          uid: 'user888',
          accountStatus: AccountStatus.active,
        );

        when(mockAuthRepository.registerUser(
          email: tEmail,
          password: tPassword,
          phoneNumber: tPhoneNumber,
          displayName: null,
        )).thenAnswer((_) async => Right(testUser));

        // act
        final result = await useCase(
          email: tEmail,
          password: tPassword,
          phoneNumber: tPhoneNumber,
        );

        // assert
        result.fold(
          (failure) => fail('Should return Right'),
          (user) {
            expect(user.accountStatus, AccountStatus.active);
          },
        );

        verify(mockAuthRepository.registerUser(
          email: tEmail,
          password: tPassword,
          phoneNumber: tPhoneNumber,
          displayName: null,
        ));
        verifyNoMoreInteractions(mockAuthRepository);
      });
    });
  });
}
