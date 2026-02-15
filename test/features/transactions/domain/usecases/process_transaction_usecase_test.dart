import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:mansour_family/core/error/failures.dart';
import 'package:mansour_family/features/transactions/data/models/transaction_model.dart';
import 'package:mansour_family/features/transactions/domain/repositories/transaction_repository.dart';
import 'package:mansour_family/features/transactions/domain/usecases/process_transaction_usecase.dart';

@GenerateMocks([TransactionRepository])
import 'process_transaction_usecase_test.mocks.dart';

void main() {
  late ProcessTransactionUseCase useCase;
  late MockTransactionRepository mockTransactionRepository;

  setUp(() {
    mockTransactionRepository = MockTransactionRepository();
    useCase = ProcessTransactionUseCase(mockTransactionRepository);
    
    // Provide dummy values for Mockito
    provideDummy<Either<Failure, String>>(
      const Right('transaction_123'),
    );
  });

  group('ProcessTransactionUseCase', () {
    final testUserId = 'user_123';
    final testFundId = 'fund_456';

    test('should reject transaction with negative amount', () async {
      // Arrange
      final params = TransactionParams(
        amount: -100.0,
        type: TransactionType.deposit,
        userId: testUserId,
        fundId: testFundId,
      );

      // Act
      final result = await useCase.call(params);

      // Assert
      expect(result.isLeft(), true);
      result.fold(
        (failure) {
          expect(failure, isA<ValidationFailure>());
          expect(failure.message, contains('greater than zero'));
        },
        (_) => fail('Should return Left for negative amount'),
      );
      verifyNever(mockTransactionRepository.createTransaction(any));
    });

    test('should reject transaction with zero amount', () async {
      // Arrange
      final params = TransactionParams(
        amount: 0.0,
        type: TransactionType.deposit,
        userId: testUserId,
        fundId: testFundId,
      );

      // Act
      final result = await useCase.call(params);

      // Assert
      expect(result.isLeft(), true);
      result.fold(
        (failure) {
          expect(failure, isA<ValidationFailure>());
          expect(failure.message, contains('greater than zero'));
        },
        (_) => fail('Should return Left for zero amount'),
      );
      verifyNever(mockTransactionRepository.createTransaction(any));
    });

    test('should reject transaction with empty user ID', () async {
      // Arrange
      final params = TransactionParams(
        amount: 100.0,
        type: TransactionType.deposit,
        userId: '',
        fundId: testFundId,
      );

      // Act
      final result = await useCase.call(params);

      // Assert
      expect(result.isLeft(), true);
      result.fold(
        (failure) {
          expect(failure, isA<ValidationFailure>());
          expect(failure.message, contains('User ID cannot be empty'));
        },
        (_) => fail('Should return Left for empty user ID'),
      );
      verifyNever(mockTransactionRepository.createTransaction(any));
    });

    test('should create transaction with valid positive amount', () async {
      // Arrange
      final params = TransactionParams(
        amount: 100.0,
        type: TransactionType.deposit,
        userId: testUserId,
        fundId: testFundId,
        description: 'Test deposit',
        proofImage: 'https://example.com/proof.jpg',
      );

      when(mockTransactionRepository.createTransaction(any))
          .thenAnswer((_) async => const Right('transaction_123'));

      // Act
      final result = await useCase.call(params);

      // Assert
      expect(result.isRight(), true);
      result.fold(
        (failure) => fail('Should return Right'),
        (transactionId) {
          expect(transactionId, 'transaction_123');
        },
      );
      verify(mockTransactionRepository.createTransaction(any)).called(1);
    });

    test('should create transaction with pending status', () async {
      // Arrange
      final params = TransactionParams(
        amount: 50.0,
        type: TransactionType.deposit,
        userId: testUserId,
        fundId: testFundId,
      );

      when(mockTransactionRepository.createTransaction(any))
          .thenAnswer((_) async => const Right('transaction_456'));

      // Act
      final result = await useCase.call(params);

      // Assert
      expect(result.isRight(), true);
      verify(mockTransactionRepository.createTransaction(argThat(
        isA<TransactionModel>()
            .having((t) => t.status, 'status', TransactionStatus.pending),
      ))).called(1);
    });

    test('should set performedBy to userId for user-created transactions', () async {
      // Arrange
      final params = TransactionParams(
        amount: 75.0,
        type: TransactionType.deposit,
        userId: testUserId,
        fundId: testFundId,
      );

      when(mockTransactionRepository.createTransaction(any))
          .thenAnswer((_) async => const Right('transaction_789'));

      // Act
      final result = await useCase.call(params);

      // Assert
      expect(result.isRight(), true);
      verify(mockTransactionRepository.createTransaction(argThat(
        isA<TransactionModel>()
            .having((t) => t.performedBy, 'performedBy', testUserId),
      ))).called(1);
    });

    test('should include userId in relatedUsers', () async {
      // Arrange
      final params = TransactionParams(
        amount: 200.0,
        type: TransactionType.deposit,
        userId: testUserId,
        fundId: testFundId,
      );

      when(mockTransactionRepository.createTransaction(any))
          .thenAnswer((_) async => const Right('transaction_abc'));

      // Act
      final result = await useCase.call(params);

      // Assert
      expect(result.isRight(), true);
      verify(mockTransactionRepository.createTransaction(argThat(
        isA<TransactionModel>()
            .having((t) => t.relatedUsers, 'relatedUsers', [testUserId]),
      ))).called(1);
    });

    test('should return failure when repository fails', () async {
      // Arrange
      final params = TransactionParams(
        amount: 100.0,
        type: TransactionType.deposit,
        userId: testUserId,
        fundId: testFundId,
      );

      when(mockTransactionRepository.createTransaction(any))
          .thenAnswer((_) async => const Left(ServerFailure('Database error')));

      // Act
      final result = await useCase.call(params);

      // Assert
      expect(result.isLeft(), true);
      result.fold(
        (failure) => expect(failure, isA<ServerFailure>()),
        (_) => fail('Should return Left'),
      );
    });

    test('should handle different transaction types', () async {
      // Arrange
      final params = TransactionParams(
        amount: 150.0,
        type: TransactionType.payout,
        userId: testUserId,
        fundId: testFundId,
      );

      when(mockTransactionRepository.createTransaction(any))
          .thenAnswer((_) async => const Right('transaction_xyz'));

      // Act
      final result = await useCase.call(params);

      // Assert
      expect(result.isRight(), true);
      verify(mockTransactionRepository.createTransaction(argThat(
        isA<TransactionModel>()
            .having((t) => t.type, 'type', TransactionType.payout),
      ))).called(1);
    });

    test('should handle transaction without fundId', () async {
      // Arrange
      final params = TransactionParams(
        amount: 100.0,
        type: TransactionType.deposit,
        userId: testUserId,
        fundId: null,
      );

      when(mockTransactionRepository.createTransaction(any))
          .thenAnswer((_) async => const Right('transaction_nofund'));

      // Act
      final result = await useCase.call(params);

      // Assert
      expect(result.isRight(), true);
      verify(mockTransactionRepository.createTransaction(argThat(
        isA<TransactionModel>()
            .having((t) => t.fundId, 'fundId', null),
      ))).called(1);
    });
  });
}
