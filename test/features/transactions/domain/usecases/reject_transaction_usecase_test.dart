import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:mansour_family/core/error/failures.dart';
import 'package:mansour_family/features/transactions/domain/repositories/transaction_repository.dart';
import 'package:mansour_family/features/transactions/domain/usecases/reject_transaction_usecase.dart';

@GenerateMocks([TransactionRepository])
import 'reject_transaction_usecase_test.mocks.dart';

void main() {
  late RejectTransactionUseCase useCase;
  late MockTransactionRepository mockTransactionRepository;

  setUp(() {
    mockTransactionRepository = MockTransactionRepository();
    useCase = RejectTransactionUseCase(mockTransactionRepository);
    
    // Provide dummy values for Mockito
    provideDummy<Either<Failure, void>>(const Right(null));
  });

  group('RejectTransactionUseCase', () {
    final testTransactionId = 'transaction_123';
    final testAdminId = 'admin_456';
    final testReason = 'Invalid proof document';

    test('should reject rejection with empty transaction ID', () async {
      // Arrange
      final params = RejectTransactionParams(
        transactionId: '',
        adminId: testAdminId,
        reason: testReason,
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
      verifyNever(mockTransactionRepository.rejectTransaction(
        transactionId: any,
        adminId: any,
        reason: any,
      ));
    });

    test('should reject rejection with empty admin ID', () async {
      // Arrange
      final params = RejectTransactionParams(
        transactionId: testTransactionId,
        adminId: '',
        reason: testReason,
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
      verifyNever(mockTransactionRepository.rejectTransaction(
        transactionId: any,
        adminId: any,
        reason: any,
      ));
    });

    test('should reject rejection with empty reason', () async {
      // Arrange
      final params = RejectTransactionParams(
        transactionId: testTransactionId,
        adminId: testAdminId,
        reason: '',
      );

      // Act
      final result = await useCase.call(params);

      // Assert
      expect(result.isLeft(), true);
      result.fold(
        (failure) {
          expect(failure, isA<ValidationFailure>());
          expect(failure.message, contains('Rejection reason cannot be empty'));
        },
        (_) => fail('Should return Left for empty reason'),
      );
      verifyNever(mockTransactionRepository.rejectTransaction(
        transactionId: any,
        adminId: any,
        reason: any,
      ));
    });

    test('should reject rejection with whitespace-only reason', () async {
      // Arrange
      final params = RejectTransactionParams(
        transactionId: testTransactionId,
        adminId: testAdminId,
        reason: '   ',
      );

      // Act
      final result = await useCase.call(params);

      // Assert
      expect(result.isLeft(), true);
      result.fold(
        (failure) {
          expect(failure, isA<ValidationFailure>());
          expect(failure.message, contains('Rejection reason cannot be empty'));
        },
        (_) => fail('Should return Left for whitespace-only reason'),
      );
      verifyNever(mockTransactionRepository.rejectTransaction(
        transactionId: any,
        adminId: any,
        reason: any,
      ));
    });

    test('should reject transaction with valid parameters', () async {
      // Arrange
      final params = RejectTransactionParams(
        transactionId: testTransactionId,
        adminId: testAdminId,
        reason: testReason,
      );

      when(mockTransactionRepository.rejectTransaction(
        transactionId: testTransactionId,
        adminId: testAdminId,
        reason: testReason,
      )).thenAnswer((_) async => const Right(null));

      // Act
      final result = await useCase.call(params);

      // Assert
      expect(result.isRight(), true);
      verify(mockTransactionRepository.rejectTransaction(
        transactionId: testTransactionId,
        adminId: testAdminId,
        reason: testReason,
      )).called(1);
    });

    test('should return failure when repository fails', () async {
      // Arrange
      final params = RejectTransactionParams(
        transactionId: testTransactionId,
        adminId: testAdminId,
        reason: testReason,
      );

      when(mockTransactionRepository.rejectTransaction(
        transactionId: testTransactionId,
        adminId: testAdminId,
        reason: testReason,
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

    test('should trigger repository rejection method with correct parameters', () async {
      // Arrange
      final params = RejectTransactionParams(
        transactionId: 'txn_abc123',
        adminId: 'admin_xyz789',
        reason: 'Insufficient funds',
      );

      when(mockTransactionRepository.rejectTransaction(
        transactionId: 'txn_abc123',
        adminId: 'admin_xyz789',
        reason: 'Insufficient funds',
      )).thenAnswer((_) async => const Right(null));

      // Act
      final result = await useCase.call(params);

      // Assert
      expect(result.isRight(), true);
      verify(mockTransactionRepository.rejectTransaction(
        transactionId: 'txn_abc123',
        adminId: 'admin_xyz789',
        reason: 'Insufficient funds',
      )).called(1);
    });

    test('should handle network errors gracefully', () async {
      // Arrange
      final params = RejectTransactionParams(
        transactionId: testTransactionId,
        adminId: testAdminId,
        reason: testReason,
      );

      when(mockTransactionRepository.rejectTransaction(
        transactionId: testTransactionId,
        adminId: testAdminId,
        reason: testReason,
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
      final params = RejectTransactionParams(
        transactionId: testTransactionId,
        adminId: testAdminId,
        reason: testReason,
      );

      when(mockTransactionRepository.rejectTransaction(
        transactionId: testTransactionId,
        adminId: testAdminId,
        reason: testReason,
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

    test('should reject deposit transaction (keeps balance unchanged)', () async {
      // Arrange
      final params = RejectTransactionParams(
        transactionId: 'deposit_txn_123',
        adminId: testAdminId,
        reason: 'Invalid receipt',
      );

      when(mockTransactionRepository.rejectTransaction(
        transactionId: 'deposit_txn_123',
        adminId: testAdminId,
        reason: 'Invalid receipt',
      )).thenAnswer((_) async => const Right(null));

      // Act
      final result = await useCase.call(params);

      // Assert
      expect(result.isRight(), true);
      // The repository layer handles the status update WITHOUT balance changes
      // This test verifies the use case correctly calls the repository
      verify(mockTransactionRepository.rejectTransaction(
        transactionId: 'deposit_txn_123',
        adminId: testAdminId,
        reason: 'Invalid receipt',
      )).called(1);
    });

    test('should reject withdrawal transaction (keeps balance unchanged)', () async {
      // Arrange
      final params = RejectTransactionParams(
        transactionId: 'withdrawal_txn_456',
        adminId: testAdminId,
        reason: 'Unauthorized withdrawal',
      );

      when(mockTransactionRepository.rejectTransaction(
        transactionId: 'withdrawal_txn_456',
        adminId: testAdminId,
        reason: 'Unauthorized withdrawal',
      )).thenAnswer((_) async => const Right(null));

      // Act
      final result = await useCase.call(params);

      // Assert
      expect(result.isRight(), true);
      // The repository layer handles the status update WITHOUT balance changes
      // This test verifies the use case correctly calls the repository
      verify(mockTransactionRepository.rejectTransaction(
        transactionId: 'withdrawal_txn_456',
        adminId: testAdminId,
        reason: 'Unauthorized withdrawal',
      )).called(1);
    });

    test('should reject loan repayment transaction (keeps balance unchanged)', () async {
      // Arrange
      final params = RejectTransactionParams(
        transactionId: 'loan_repayment_txn_789',
        adminId: testAdminId,
        reason: 'Payment not verified',
      );

      when(mockTransactionRepository.rejectTransaction(
        transactionId: 'loan_repayment_txn_789',
        adminId: testAdminId,
        reason: 'Payment not verified',
      )).thenAnswer((_) async => const Right(null));

      // Act
      final result = await useCase.call(params);

      // Assert
      expect(result.isRight(), true);
      verify(mockTransactionRepository.rejectTransaction(
        transactionId: 'loan_repayment_txn_789',
        adminId: testAdminId,
        reason: 'Payment not verified',
      )).called(1);
    });

    test('should handle long rejection reasons', () async {
      // Arrange
      final longReason = 'This is a very long rejection reason that provides detailed '
          'explanation for why the transaction was rejected. It includes multiple '
          'sentences and provides comprehensive feedback to the user about what '
          'went wrong and how they can correct it in the future.';
      
      final params = RejectTransactionParams(
        transactionId: testTransactionId,
        adminId: testAdminId,
        reason: longReason,
      );

      when(mockTransactionRepository.rejectTransaction(
        transactionId: testTransactionId,
        adminId: testAdminId,
        reason: longReason,
      )).thenAnswer((_) async => const Right(null));

      // Act
      final result = await useCase.call(params);

      // Assert
      expect(result.isRight(), true);
      verify(mockTransactionRepository.rejectTransaction(
        transactionId: testTransactionId,
        adminId: testAdminId,
        reason: longReason,
      )).called(1);
    });

    test('should handle rejection reason with special characters', () async {
      // Arrange
      final specialReason = 'Invalid proof: receipt #123-456! @#\$%';
      
      final params = RejectTransactionParams(
        transactionId: testTransactionId,
        adminId: testAdminId,
        reason: specialReason,
      );

      when(mockTransactionRepository.rejectTransaction(
        transactionId: testTransactionId,
        adminId: testAdminId,
        reason: specialReason,
      )).thenAnswer((_) async => const Right(null));

      // Act
      final result = await useCase.call(params);

      // Assert
      expect(result.isRight(), true);
      verify(mockTransactionRepository.rejectTransaction(
        transactionId: testTransactionId,
        adminId: testAdminId,
        reason: specialReason,
      )).called(1);
    });
  });
}
