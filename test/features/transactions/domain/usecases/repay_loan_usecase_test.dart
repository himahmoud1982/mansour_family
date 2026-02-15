import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:mansour_family/core/error/failures.dart';
import 'package:mansour_family/features/transactions/data/models/transaction_model.dart';
import 'package:mansour_family/features/transactions/domain/repositories/transaction_repository.dart';
import 'package:mansour_family/features/transactions/domain/usecases/repay_loan_usecase.dart';

@GenerateMocks([TransactionRepository])
import 'repay_loan_usecase_test.mocks.dart';

void main() {
  // Provide dummy values for Mockito
  setUpAll(() {
    // Provide dummy for Either<Failure, String>
    provideDummy<Either<Failure, String>>(
      const Right(''),
    );
  });

  late RepayLoanUseCase useCase;
  late MockTransactionRepository mockTransactionRepository;

  setUp(() {
    mockTransactionRepository = MockTransactionRepository();
    useCase = RepayLoanUseCase(mockTransactionRepository);
  });

  group('RepayLoanUseCase', () {
    const tUserId = 'user123';
    const tAmount = 500.0;
    const tFundId = 'fund456';
    const tTransactionId = 'tx789';

    group('validation', () {
      test('should return ValidationFailure when userId is empty', () async {
        // arrange
        const params = RepayLoanParams(
          userId: '',
          amount: tAmount,
          fundId: tFundId,
        );

        // act
        final result = await useCase(params);

        // assert
        expect(result, const Left(ValidationFailure('User ID cannot be empty')));
        verifyZeroInteractions(mockTransactionRepository);
      });

      test('should return ValidationFailure when amount is zero', () async {
        // arrange
        const params = RepayLoanParams(
          userId: tUserId,
          amount: 0.0,
          fundId: tFundId,
        );

        // act
        final result = await useCase(params);

        // assert
        expect(result, const Left(ValidationFailure('Repayment amount must be greater than zero')));
        verifyZeroInteractions(mockTransactionRepository);
      });

      test('should return ValidationFailure when amount is negative', () async {
        // arrange
        const params = RepayLoanParams(
          userId: tUserId,
          amount: -100.0,
          fundId: tFundId,
        );

        // act
        final result = await useCase(params);

        // assert
        expect(result, const Left(ValidationFailure('Repayment amount must be greater than zero')));
        verifyZeroInteractions(mockTransactionRepository);
      });
    });

    group('success scenarios', () {
      test('should create loan repayment transaction with approved status', () async {
        // arrange
        const params = RepayLoanParams(
          userId: tUserId,
          amount: tAmount,
          fundId: tFundId,
        );

        when(mockTransactionRepository.createSystemTransaction(any))
            .thenAnswer((_) async => const Right(tTransactionId));

        // act
        final result = await useCase(params);

        // assert
        result.fold(
          (failure) => fail('Should return Right'),
          (transactionId) {
            expect(transactionId, tTransactionId);
          },
        );

        verify(mockTransactionRepository.createSystemTransaction(argThat(
          isA<TransactionModel>()
              .having((t) => t.type, 'type', TransactionType.loanRepayment)
              .having((t) => t.amount, 'amount', tAmount)
              .having((t) => t.status, 'status', TransactionStatus.approved)
              .having((t) => t.relatedUsers, 'relatedUsers', [tUserId])
              .having((t) => t.fundId, 'fundId', tFundId)
              .having((t) => t.performedBy, 'performedBy', tUserId),
        )));
        verifyNoMoreInteractions(mockTransactionRepository);
      });

      test('should create loan repayment transaction without fundId', () async {
        // arrange
        const params = RepayLoanParams(
          userId: tUserId,
          amount: tAmount,
          fundId: null,
        );

        when(mockTransactionRepository.createSystemTransaction(any))
            .thenAnswer((_) async => const Right(tTransactionId));

        // act
        final result = await useCase(params);

        // assert
        result.fold(
          (failure) => fail('Should return Right'),
          (transactionId) {
            expect(transactionId, tTransactionId);
          },
        );

        verify(mockTransactionRepository.createSystemTransaction(argThat(
          isA<TransactionModel>()
              .having((t) => t.fundId, 'fundId', null),
        )));
      });

      test('should set performedBy to userId for loan repayment', () async {
        // arrange
        const params = RepayLoanParams(
          userId: tUserId,
          amount: tAmount,
          fundId: tFundId,
        );

        when(mockTransactionRepository.createSystemTransaction(any))
            .thenAnswer((_) async => const Right(tTransactionId));

        // act
        final result = await useCase(params);

        // assert
        result.fold(
          (failure) => fail('Should return Right'),
          (transactionId) {
            expect(transactionId, tTransactionId);
          },
        );

        verify(mockTransactionRepository.createSystemTransaction(argThat(
          isA<TransactionModel>()
              .having((t) => t.performedBy, 'performedBy', tUserId),
        )));
      });
    });

    group('error handling', () {
      test('should return failure when transaction repository fails', () async {
        // arrange
        const params = RepayLoanParams(
          userId: tUserId,
          amount: tAmount,
          fundId: tFundId,
        );

        const tFailure = ServerFailure('Failed to create transaction');

        when(mockTransactionRepository.createSystemTransaction(any))
            .thenAnswer((_) async => const Left(tFailure));

        // act
        final result = await useCase(params);

        // assert
        expect(result, const Left(tFailure));
        verify(mockTransactionRepository.createSystemTransaction(any));
        verifyNoMoreInteractions(mockTransactionRepository);
      });

      test('should return GeneralFailure when an unexpected error occurs', () async {
        // arrange
        const params = RepayLoanParams(
          userId: tUserId,
          amount: tAmount,
          fundId: tFundId,
        );

        when(mockTransactionRepository.createSystemTransaction(any))
            .thenThrow(Exception('Unexpected error'));

        // act
        final result = await useCase(params);

        // assert
        expect(result, isA<Left<Failure, String>>());
        verify(mockTransactionRepository.createSystemTransaction(any));
        verifyNoMoreInteractions(mockTransactionRepository);
      });
    });

    group('edge cases', () {
      test('should handle very large repayment amounts', () async {
        // arrange
        const params = RepayLoanParams(
          userId: tUserId,
          amount: 1000000.0,
          fundId: tFundId,
        );

        when(mockTransactionRepository.createSystemTransaction(any))
            .thenAnswer((_) async => const Right(tTransactionId));

        // act
        final result = await useCase(params);

        // assert
        result.fold(
          (failure) => fail('Should return Right'),
          (transactionId) {
            expect(transactionId, tTransactionId);
          },
        );

        verify(mockTransactionRepository.createSystemTransaction(argThat(
          isA<TransactionModel>()
              .having((t) => t.amount, 'amount', 1000000.0),
        )));
      });

      test('should handle very small repayment amounts', () async {
        // arrange
        const params = RepayLoanParams(
          userId: tUserId,
          amount: 0.01,
          fundId: tFundId,
        );

        when(mockTransactionRepository.createSystemTransaction(any))
            .thenAnswer((_) async => const Right(tTransactionId));

        // act
        final result = await useCase(params);

        // assert
        result.fold(
          (failure) => fail('Should return Right'),
          (transactionId) {
            expect(transactionId, tTransactionId);
          },
        );

        verify(mockTransactionRepository.createSystemTransaction(argThat(
          isA<TransactionModel>()
              .having((t) => t.amount, 'amount', 0.01),
        )));
      });

      test('should handle partial loan repayment', () async {
        // arrange
        const params = RepayLoanParams(
          userId: tUserId,
          amount: 250.0,
          fundId: tFundId,
        );

        when(mockTransactionRepository.createSystemTransaction(any))
            .thenAnswer((_) async => const Right(tTransactionId));

        // act
        final result = await useCase(params);

        // assert
        result.fold(
          (failure) => fail('Should return Right'),
          (transactionId) {
            expect(transactionId, tTransactionId);
          },
        );

        verify(mockTransactionRepository.createSystemTransaction(argThat(
          isA<TransactionModel>()
              .having((t) => t.amount, 'amount', 250.0),
        )));
      });

      test('should handle full loan repayment', () async {
        // arrange
        const params = RepayLoanParams(
          userId: tUserId,
          amount: 1000.0,
          fundId: tFundId,
        );

        when(mockTransactionRepository.createSystemTransaction(any))
            .thenAnswer((_) async => const Right(tTransactionId));

        // act
        final result = await useCase(params);

        // assert
        result.fold(
          (failure) => fail('Should return Right'),
          (transactionId) {
            expect(transactionId, tTransactionId);
          },
        );

        verify(mockTransactionRepository.createSystemTransaction(argThat(
          isA<TransactionModel>()
              .having((t) => t.amount, 'amount', 1000.0),
        )));
      });

      test('should handle repayment with decimal amounts', () async {
        // arrange
        const params = RepayLoanParams(
          userId: tUserId,
          amount: 123.45,
          fundId: tFundId,
        );

        when(mockTransactionRepository.createSystemTransaction(any))
            .thenAnswer((_) async => const Right(tTransactionId));

        // act
        final result = await useCase(params);

        // assert
        result.fold(
          (failure) => fail('Should return Right'),
          (transactionId) {
            expect(transactionId, tTransactionId);
          },
        );

        verify(mockTransactionRepository.createSystemTransaction(argThat(
          isA<TransactionModel>()
              .having((t) => t.amount, 'amount', 123.45),
        )));
      });
    });

    group('transaction creation verification', () {
      test('should create transaction with correct timestamps', () async {
        // arrange
        const params = RepayLoanParams(
          userId: tUserId,
          amount: tAmount,
          fundId: tFundId,
        );

        when(mockTransactionRepository.createSystemTransaction(any))
            .thenAnswer((_) async => const Right(tTransactionId));

        // act
        final result = await useCase(params);

        // assert
        result.fold(
          (failure) => fail('Should return Right'),
          (transactionId) {
            expect(transactionId, tTransactionId);
          },
        );

        verify(mockTransactionRepository.createSystemTransaction(argThat(
          isA<TransactionModel>()
              .having((t) => t.createdAt, 'createdAt', isNotNull)
              .having((t) => t.updatedAt, 'updatedAt', isNotNull),
        )));
      });

      test('should create transaction with empty transactionId (to be generated)', () async {
        // arrange
        const params = RepayLoanParams(
          userId: tUserId,
          amount: tAmount,
          fundId: tFundId,
        );

        when(mockTransactionRepository.createSystemTransaction(any))
            .thenAnswer((_) async => const Right(tTransactionId));

        // act
        final result = await useCase(params);

        // assert
        result.fold(
          (failure) => fail('Should return Right'),
          (transactionId) {
            expect(transactionId, tTransactionId);
          },
        );

        verify(mockTransactionRepository.createSystemTransaction(argThat(
          isA<TransactionModel>()
              .having((t) => t.transactionId, 'transactionId', ''),
        )));
      });
    });
  });
}
