import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:mansour_family/core/error/failures.dart';
import 'package:mansour_family/features/transactions/domain/repositories/transaction_repository.dart';
import 'package:mansour_family/features/transactions/domain/usecases/approve_transaction_usecase.dart';

@GenerateMocks([TransactionRepository])
import 'approve_transaction_usecase_test.mocks.dart';

void main() {
  late ApproveTransactionUseCase useCase;
  late MockTransactionRepository mockTransactionRepository;

  setUp(() {
    mockTransactionRepository = MockTransactionRepository();
    useCase = ApproveTransactionUseCase(mockTransactionRepository);
    
    // Provide dummy values for Mockito
    provideDummy<Either<Failure, void>>(const Right(null));
  });

  group('ApproveTransactionUseCase', () {
    final testTransactionId = 'transaction_123';
    final testAdminId = 'admin_456';

    test('should reject approval with empty transaction ID', () async {
      // Arrange
      final params = ApproveTransactionParams(
        transactionId: '',
        adminId: testAdminId,
      );

      // Act
      final result = await useCase.call(params);

      // Assert
      expect(result.isLeft(), true);
      result.fold(
        (failure) {
          expect(failure, isA<ValidationFailure>());
          expect(failure.message, contains('Transaction ID cannot be empty'));
        },
        (_) => fail('Should return Left for empty transaction ID'),
      );
      verifyNever(mockTransactionRepository.approveTransaction(
        transactionId: any,
        adminId: any,
      ));
    });

    test('should reject approval with empty admin ID', () async {
      // Arrange
      final params = ApproveTransactionParams(
        transactionId: testTransactionId,
        adminId: '',
      );

      // Act
      final result = await useCase.call(params);

      // Assert
      expect(result.isLeft(), true);
      result.fold(
        (failure) {
          expect(failure, isA<ValidationFailure>());
          expect(failure.message, contains('Admin ID cannot be empty'));
        },
        (_) => fail('Should return Left for empty admin ID'),
      );
      verifyNever(mockTransactionRepository.approveTransaction(
        transactionId: any,
        adminId: any,
      ));
    });

    test('should approve transaction with valid parameters', () async {
      // Arrange
      final params = ApproveTransactionParams(
        transactionId: testTransactionId,
        adminId: testAdminId,
      );

      when(mockTransactionRepository.approveTransaction(
        transactionId: testTransactionId,
        adminId: testAdminId,
      )).thenAnswer((_) async => const Right(null));

      // Act
      final result = await useCase.call(params);

      // Assert
      expect(result.isRight(), true);
      verify(mockTransactionRepository.approveTransaction(
        transactionId: testTransactionId,
        adminId: testAdminId,
      )).called(1);
    });

    test('should return failure when repository fails', () async {
      // Arrange
      final params = ApproveTransactionParams(
        transactionId: testTransactionId,
        adminId: testAdminId,
      );

      when(mockTransactionRepository.approveTransaction(
        transactionId: testTransactionId,
        adminId: testAdminId,
      )).thenAnswer((_) async => const Left(ServerFailure('Transaction not found')));

      // Act
      final result = await useCase.call(params);

      // Assert
      expect(result.isLeft(), true);
      result.fold(
        (failure) => expect(failure, isA<ServerFailure>()),
        (_) => fail('Should return Left'),
      );
    });

    test('should trigger repository approval method with correct parameters', () async {
      // Arrange
      final params = ApproveTransactionParams(
        transactionId: 'txn_abc123',
        adminId: 'admin_xyz789',
      );

      when(mockTransactionRepository.approveTransaction(
        transactionId: 'txn_abc123',
        adminId: 'admin_xyz789',
      )).thenAnswer((_) async => const Right(null));

      // Act
      final result = await useCase.call(params);

      // Assert
      expect(result.isRight(), true);
      verify(mockTransactionRepository.approveTransaction(
        transactionId: 'txn_abc123',
        adminId: 'admin_xyz789',
      )).called(1);
    });

    test('should handle network errors gracefully', () async {
      // Arrange
      final params = ApproveTransactionParams(
        transactionId: testTransactionId,
        adminId: testAdminId,
      );

      when(mockTransactionRepository.approveTransaction(
        transactionId: testTransactionId,
        adminId: testAdminId,
      )).thenAnswer((_) async => const Left(NetworkFailure('Network error')));

      // Act
      final result = await useCase.call(params);

      // Assert
      expect(result.isLeft(), true);
      result.fold(
        (failure) => expect(failure, isA<NetworkFailure>()),
        (_) => fail('Should return Left'),
      );
    });

    test('should handle general exceptions', () async {
      // Arrange
      final params = ApproveTransactionParams(
        transactionId: testTransactionId,
        adminId: testAdminId,
      );

      when(mockTransactionRepository.approveTransaction(
        transactionId: testTransactionId,
        adminId: testAdminId,
      )).thenThrow(Exception('Unexpected error'));

      // Act
      final result = await useCase.call(params);

      // Assert
      expect(result.isLeft(), true);
      result.fold(
        (failure) => expect(failure, isA<GeneralFailure>()),
        (_) => fail('Should return Left'),
      );
    });

    test('should approve deposit transaction (increases wallet balance)', () async {
      // Arrange
      final params = ApproveTransactionParams(
        transactionId: 'deposit_txn_123',
        adminId: testAdminId,
      );

      when(mockTransactionRepository.approveTransaction(
        transactionId: 'deposit_txn_123',
        adminId: testAdminId,
      )).thenAnswer((_) async => const Right(null));

      // Act
      final result = await useCase.call(params);

      // Assert
      expect(result.isRight(), true);
      // The repository layer handles the atomic balance update
      // This test verifies the use case correctly calls the repository
      verify(mockTransactionRepository.approveTransaction(
        transactionId: 'deposit_txn_123',
        adminId: testAdminId,
      )).called(1);
    });

    test('should approve withdrawal transaction (decreases wallet balance)', () async {
      // Arrange
      final params = ApproveTransactionParams(
        transactionId: 'withdrawal_txn_456',
        adminId: testAdminId,
      );

      when(mockTransactionRepository.approveTransaction(
        transactionId: 'withdrawal_txn_456',
        adminId: testAdminId,
      )).thenAnswer((_) async => const Right(null));

      // Act
      final result = await useCase.call(params);

      // Assert
      expect(result.isRight(), true);
      // The repository layer handles the atomic balance update
      // This test verifies the use case correctly calls the repository
      verify(mockTransactionRepository.approveTransaction(
        transactionId: 'withdrawal_txn_456',
        adminId: testAdminId,
      )).called(1);
    });

    test('should approve loan repayment transaction (decreases wallet balance)', () async {
      // Arrange
      final params = ApproveTransactionParams(
        transactionId: 'loan_repayment_txn_789',
        adminId: testAdminId,
      );

      when(mockTransactionRepository.approveTransaction(
        transactionId: 'loan_repayment_txn_789',
        adminId: testAdminId,
      )).thenAnswer((_) async => const Right(null));

      // Act
      final result = await useCase.call(params);

      // Assert
      expect(result.isRight(), true);
      verify(mockTransactionRepository.approveTransaction(
        transactionId: 'loan_repayment_txn_789',
        adminId: testAdminId,
      )).called(1);
    });
  });
}
