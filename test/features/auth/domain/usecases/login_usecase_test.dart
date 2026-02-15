import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:mansour_family/core/error/failures.dart';
import 'package:mansour_family/features/auth/domain/entities/user.dart';
import 'package:mansour_family/features/auth/domain/repositories/auth_repository.dart';
import 'package:mansour_family/features/auth/domain/usecases/login_usecase.dart';

@GenerateMocks([AuthRepository])
import 'login_usecase_test.mocks.dart';

void main() {
  // Provide dummy values for Mockito
  setUpAll(() {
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

  late LoginUseCase useCase;
  late MockAuthRepository mockAuthRepository;

  setUp(() {
    mockAuthRepository = MockAuthRepository();
    useCase = LoginUseCase(mockAuthRepository);
  });

  group('LoginUseCase', () {
    const tEmail = 'test@example.com';
    const tPassword = 'password123';

    // Helper function to create a test user
    User createTestUser({
      required String uid,
      required AccountStatus accountStatus,
    }) {
      return User(
        uid: uid,
        email: tEmail,
        phoneNumber: '+962123456789',
        displayName: 'Test User',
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

    group('successful login', () {
      test('should return user when login is successful with active account', () async {
        // arrange
        final testUser = createTestUser(
          uid: 'user123',
          accountStatus: AccountStatus.active,
        );

        when(mockAuthRepository.login(
          email: tEmail,
          password: tPassword,
        )).thenAnswer((_) async => Right(testUser));

        // act
        final result = await useCase(
          email: tEmail,
          password: tPassword,
        );

        // assert
        result.fold(
          (failure) => fail('Should return Right'),
          (user) {
            expect(user.uid, 'user123');
            expect(user.email, tEmail);
            expect(user.accountStatus, AccountStatus.active);
            expect(user.isAllowed, true);
            expect(user.isPendingApproval, false);
            expect(user.isBanned, false);
          },
        );

        verify(mockAuthRepository.login(
          email: tEmail,
          password: tPassword,
        ));
        verifyNoMoreInteractions(mockAuthRepository);
      });
    });

    group('account status checks', () {
      test('should return PendingApprovalFailure when account status is pending_approval', () async {
        // arrange
        const tFailure = PendingApprovalFailure();

        when(mockAuthRepository.login(
          email: tEmail,
          password: tPassword,
        )).thenAnswer((_) async => const Left(tFailure));

        // act
        final result = await useCase(
          email: tEmail,
          password: tPassword,
        );

        // assert
        expect(result, const Left(tFailure));
        result.fold(
          (failure) {
            expect(failure, isA<PendingApprovalFailure>());
            expect(failure.message, contains('قيد المراجعة'));
          },
          (_) => fail('Should return Left'),
        );

        verify(mockAuthRepository.login(
          email: tEmail,
          password: tPassword,
        ));
        verifyNoMoreInteractions(mockAuthRepository);
      });

      test('should return BannedFailure when account status is banned', () async {
        // arrange
        const tFailure = BannedFailure();

        when(mockAuthRepository.login(
          email: tEmail,
          password: tPassword,
        )).thenAnswer((_) async => const Left(tFailure));

        // act
        final result = await useCase(
          email: tEmail,
          password: tPassword,
        );

        // assert
        expect(result, const Left(tFailure));
        result.fold(
          (failure) {
            expect(failure, isA<BannedFailure>());
            expect(failure.message, contains('تم تعليق حسابك'));
          },
          (_) => fail('Should return Left'),
        );

        verify(mockAuthRepository.login(
          email: tEmail,
          password: tPassword,
        ));
        verifyNoMoreInteractions(mockAuthRepository);
      });

      test('should block pending users from logging in', () async {
        // arrange
        const tFailure = PendingApprovalFailure();

        when(mockAuthRepository.login(
          email: tEmail,
          password: tPassword,
        )).thenAnswer((_) async => const Left(tFailure));

        // act
        final result = await useCase(
          email: tEmail,
          password: tPassword,
        );

        // assert
        expect(result, isA<Left<Failure, User>>());
        result.fold(
          (failure) {
            expect(failure, isA<PendingApprovalFailure>());
            // Verify the Arabic error message
            expect(failure.message, contains('حسابك قيد المراجعة'));
          },
          (_) => fail('Should return Left'),
        );

        verify(mockAuthRepository.login(
          email: tEmail,
          password: tPassword,
        ));
        verifyNoMoreInteractions(mockAuthRepository);
      });

      test('should block banned users from logging in', () async {
        // arrange
        const tFailure = BannedFailure();

        when(mockAuthRepository.login(
          email: tEmail,
          password: tPassword,
        )).thenAnswer((_) async => const Left(tFailure));

        // act
        final result = await useCase(
          email: tEmail,
          password: tPassword,
        );

        // assert
        expect(result, isA<Left<Failure, User>>());
        result.fold(
          (failure) {
            expect(failure, isA<BannedFailure>());
            // Verify the Arabic error message
            expect(failure.message, contains('تم تعليق حسابك'));
          },
          (_) => fail('Should return Left'),
        );

        verify(mockAuthRepository.login(
          email: tEmail,
          password: tPassword,
        ));
        verifyNoMoreInteractions(mockAuthRepository);
      });
    });

    group('error handling', () {
      test('should return AuthFailure when authentication fails', () async {
        // arrange
        const tFailure = AuthFailure('Invalid email or password');

        when(mockAuthRepository.login(
          email: tEmail,
          password: tPassword,
        )).thenAnswer((_) async => const Left(tFailure));

        // act
        final result = await useCase(
          email: tEmail,
          password: tPassword,
        );

        // assert
        expect(result, const Left(tFailure));
        verify(mockAuthRepository.login(
          email: tEmail,
          password: tPassword,
        ));
        verifyNoMoreInteractions(mockAuthRepository);
      });

      test('should return NetworkFailure when there is no internet connection', () async {
        // arrange
        const tFailure = NetworkFailure('No internet connection');

        when(mockAuthRepository.login(
          email: tEmail,
          password: tPassword,
        )).thenAnswer((_) async => const Left(tFailure));

        // act
        final result = await useCase(
          email: tEmail,
          password: tPassword,
        );

        // assert
        expect(result, const Left(tFailure));
        verify(mockAuthRepository.login(
          email: tEmail,
          password: tPassword,
        ));
        verifyNoMoreInteractions(mockAuthRepository);
      });

      test('should return GeneralFailure when an unexpected error occurs', () async {
        // arrange
        const tFailure = GeneralFailure('Unknown error occurred');

        when(mockAuthRepository.login(
          email: tEmail,
          password: tPassword,
        )).thenAnswer((_) async => const Left(tFailure));

        // act
        final result = await useCase(
          email: tEmail,
          password: tPassword,
        );

        // assert
        expect(result, const Left(tFailure));
        verify(mockAuthRepository.login(
          email: tEmail,
          password: tPassword,
        ));
        verifyNoMoreInteractions(mockAuthRepository);
      });
    });

    group('edge cases', () {
      test('should handle email with special characters', () async {
        // arrange
        const tEmail = 'user+test@example.com';
        final testUser = createTestUser(
          uid: 'user456',
          accountStatus: AccountStatus.active,
        ).copyWith(email: tEmail);

        when(mockAuthRepository.login(
          email: tEmail,
          password: tPassword,
        )).thenAnswer((_) async => Right(testUser));

        // act
        final result = await useCase(
          email: tEmail,
          password: tPassword,
        );

        // assert
        result.fold(
          (failure) => fail('Should return Right'),
          (user) {
            expect(user.email, tEmail);
            expect(user.accountStatus, AccountStatus.active);
          },
        );

        verify(mockAuthRepository.login(
          email: tEmail,
          password: tPassword,
        ));
        verifyNoMoreInteractions(mockAuthRepository);
      });

      test('should handle password with special characters', () async {
        // arrange
        const tPassword = 'P@ssw0rd!123';
        final testUser = createTestUser(
          uid: 'user789',
          accountStatus: AccountStatus.active,
        );

        when(mockAuthRepository.login(
          email: tEmail,
          password: tPassword,
        )).thenAnswer((_) async => Right(testUser));

        // act
        final result = await useCase(
          email: tEmail,
          password: tPassword,
        );

        // assert
        result.fold(
          (failure) => fail('Should return Right'),
          (user) {
            expect(user.accountStatus, AccountStatus.active);
          },
        );

        verify(mockAuthRepository.login(
          email: tEmail,
          password: tPassword,
        ));
        verifyNoMoreInteractions(mockAuthRepository);
      });

      test('should handle long password', () async {
        // arrange
        final tPassword = 'a' * 100;
        final testUser = createTestUser(
          uid: 'user999',
          accountStatus: AccountStatus.active,
        );

        when(mockAuthRepository.login(
          email: tEmail,
          password: tPassword,
        )).thenAnswer((_) async => Right(testUser));

        // act
        final result = await useCase(
          email: tEmail,
          password: tPassword,
        );

        // assert
        result.fold(
          (failure) => fail('Should return Right'),
          (user) {
            expect(user.accountStatus, AccountStatus.active);
          },
        );

        verify(mockAuthRepository.login(
          email: tEmail,
          password: tPassword,
        ));
        verifyNoMoreInteractions(mockAuthRepository);
      });
    });
  });
}
