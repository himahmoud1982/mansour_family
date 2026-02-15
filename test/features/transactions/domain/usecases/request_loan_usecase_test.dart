import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:mansour_family/core/error/failures.dart';
import 'package:mansour_family/features/transactions/domain/repositories/transaction_repository.dart';
import 'package:mansour_family/features/transactions/domain/usecases/check_loan_eligibility_usecase.dart';
import 'package:mansour_family/features/transactions/domain/usecases/request_loan_usecase.dart';
import 'package:mansour_family/features/transactions/data/models/transaction_model.dart';

@GenerateMocks([TransactionRepository, CheckLoanEligibilityUseCase])
import 'request_loan_usecase_test.mocks.dart';

void main() {
  // Provide dummy values for Mockito
  setUpAll(() {
    // Provide dummy for Either<Failure, String>
    provideDummy<Either<Failure, String>>(
      const Right(''),
    );
    
    // Provide dummy for Either<Failure, LoanEligibilityResult>
    provideDummy<Either<Failure, LoanEligibilityResult>>(
      Right(LoanEligibilityResult(
        isEligible: true,
        reason: null,
        consecutiveMonthsContributed: 3,
        requiredMonths: 3,
      )),
    );
  });

  late RequestLoanUseCase useCase;
  late MockTransactionRepository mockTransactionRepository;
  late MockCheckLoanEligibilityUseCase mockCheckLoanEligibilityUseCase;

  setUp(() {
    mockTransactionRepository = MockTransactionRepository();
    mockCheckLoanEligibilityUseCase = MockCheckLoanEligibilityUseCase();
    useCase = RequestLoanUseCase(
      mockTransactionRepository,
      mockCheckLoanEligibilityUseCase,
    );
  });

  group('RequestLoanUseCase', () {
    const tUserId = 'user123';
    const tFundId = 'fund456';
    const tAmount = 1000.0;
    const tReason = 'Medical emergency';
    const tTransactionId = 'tx789';

    group('validation', () {
      test('should return ValidationFailure when userId is empty', () async {
        // arrange
        const params = RequestLoanParams(
          userId: '',
          fundId: tFundId,
          amount: tAmount,
          reason: tReason,
        );

        // act
        final result = await useCase(params);

        // assert
        expect(result, const Left(ValidationFailure('معرف المستخدم لا يمكن أن يكون فارغاً')));
        verifyZeroInteractions(mockCheckLoanEligibilityUseCase);
        verifyZeroInteractions(mockTransactionRepository);
      });

      test('should return ValidationFailure when fundId is empty', () async {
        // arrange
        const params = RequestLoanParams(
          userId: tUserId,
          fundId: '',
          amount: tAmount,
          reason: tReason,
        );

        // act
        final result = await useCase(params);

        // assert
        expect(result, const Left(ValidationFailure('معرف الصندوق لا يمكن أن يكون فارغاً')));
        verifyZeroInteractions(mockCheckLoanEligibilityUseCase);
        verifyZeroInteractions(mockTransactionRepository);
      });

      test('should return ValidationFailure when amount is zero', () async {
        // arrange
        const params = RequestLoanParams(
          userId: tUserId,
          fundId: tFundId,
          amount: 0.0,
          reason: tReason,
        );

        // act
        final result = await useCase(params);

        // assert
        expect(result, const Left(ValidationFailure('يجب أن يكون مبلغ القرض أكبر من الصفر')));
        verifyZeroInteractions(mockCheckLoanEligibilityUseCase);
        verifyZeroInteractions(mockTransactionRepository);
      });

      test('should return ValidationFailure when amount is negative', () async {
        // arrange
        const params = RequestLoanParams(
          userId: tUserId,
          fundId: tFundId,
          amount: -100.0,
          reason: tReason,
        );

        // act
        final result = await useCase(params);

        // assert
        expect(result, const Left(ValidationFailure('Loan amount must be greater than zero')));
        verifyZeroInteractions(mockCheckLoanEligibilityUseCase);
        verifyZeroInteractions(mockTransactionRepository);
      });

      test('should return ValidationFailure when reason is empty', () async {
        // arrange
        const params = RequestLoanParams(
          userId: tUserId,
          fundId: tFundId,
          amount: tAmount,
          reason: '',
        );

        // act
        final result = await useCase(params);

        // assert
        expect(result, const Left(ValidationFailure('سبب القرض لا يمكن أن يكون فارغاً')));
        verifyZeroInteractions(mockCheckLoanEligibilityUseCase);
        verifyZeroInteractions(mockTransactionRepository);
      });

      test('should return ValidationFailure when reason is only whitespace', () async {
        // arrange
        const params = RequestLoanParams(
          userId: tUserId,
          fundId: tFundId,
          amount: tAmount,
          reason: '   ',
        );

        // act
        final result = await useCase(params);

        // assert
        expect(result, const Left(ValidationFailure('Loan reason cannot be empty')));
        verifyZeroInteractions(mockCheckLoanEligibilityUseCase);
        verifyZeroInteractions(mockTransactionRepository);
      });
    });

    group('eligibility check', () {
      test('should return ValidationFailure when user is not eligible for loan', () async {
        // arrange
        const params = RequestLoanParams(
          userId: tUserId,
          fundId: tFundId,
          amount: tAmount,
          reason: tReason,
        );

        const eligibilityResult = LoanEligibilityResult(
          isEligible: false,
          reason: 'Member must contribute for at least 3 consecutive months. Current: 1 month(s)',
          consecutiveMonthsContributed: 1,
          requiredMonths: 3,
        );

        when(mockCheckLoanEligibilityUseCase(
          uid: tUserId,
          fundId: tFundId,
        )).thenAnswer((_) async => const Right(eligibilityResult));

        // act
        final result = await useCase(params);

        // assert
        expect(
          result,
          const Left(ValidationFailure(
            'Member must contribute for at least 3 consecutive months. Current: 1 month(s)',
          )),
        );
        verify(mockCheckLoanEligibilityUseCase(uid: tUserId, fundId: tFundId));
        verifyNoMoreInteractions(mockCheckLoanEligibilityUseCase);
        verifyZeroInteractions(mockTransactionRepository);
      });

      test('should return ValidationFailure when eligibility check fails', () async {
        // arrange
        const params = RequestLoanParams(
          userId: tUserId,
          fundId: tFundId,
          amount: tAmount,
          reason: tReason,
        );

        const tFailure = ServerFailure('Database error');

        when(mockCheckLoanEligibilityUseCase(
          uid: tUserId,
          fundId: tFundId,
        )).thenAnswer((_) async => const Left(tFailure));

        // act
        final result = await useCase(params);

        // assert
        expect(result, const Left(tFailure));
        verify(mockCheckLoanEligibilityUseCase(uid: tUserId, fundId: tFundId));
        verifyNoMoreInteractions(mockCheckLoanEligibilityUseCase);
        verifyZeroInteractions(mockTransactionRepository);
      });
    });

    group('success scenarios', () {
      test('should create loan request transaction when user is eligible', () async {
        // arrange
        const params = RequestLoanParams(
          userId: tUserId,
          fundId: tFundId,
          amount: tAmount,
          reason: tReason,
        );

        const eligibilityResult = LoanEligibilityResult(
          isEligible: true,
          consecutiveMonthsContributed: 3,
          requiredMonths: 3,
        );

        when(mockCheckLoanEligibilityUseCase(
          uid: tUserId,
          fundId: tFundId,
        )).thenAnswer((_) async => const Right(eligibilityResult));

        when(mockTransactionRepository.createTransaction(any))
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

        verify(mockCheckLoanEligibilityUseCase(uid: tUserId, fundId: tFundId));
        verify(mockTransactionRepository.createTransaction(argThat(
          isA<TransactionModel>()
              .having((t) => t.type, 'type', TransactionType.loanRequest)
              .having((t) => t.amount, 'amount', tAmount)
              .having((t) => t.status, 'status', TransactionStatus.pending)
              .having((t) => t.relatedUsers, 'relatedUsers', [tUserId])
              .having((t) => t.performedBy, 'performedBy', tUserId)
              .having((t) => t.fundId, 'fundId', tFundId),
        )));
        verifyNoMoreInteractions(mockCheckLoanEligibilityUseCase);
        verifyNoMoreInteractions(mockTransactionRepository);
      });

      test('should create loan request with correct description', () async {
        // arrange
        const params = RequestLoanParams(
          userId: tUserId,
          fundId: tFundId,
          amount: tAmount,
          reason: tReason,
        );

        const eligibilityResult = LoanEligibilityResult(
          isEligible: true,
          consecutiveMonthsContributed: 3,
          requiredMonths: 3,
        );

        when(mockCheckLoanEligibilityUseCase(
          uid: tUserId,
          fundId: tFundId,
        )).thenAnswer((_) async => const Right(eligibilityResult));

        when(mockTransactionRepository.createTransaction(any))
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

        verify(mockTransactionRepository.createTransaction(argThat(
          isA<TransactionModel>()
              .having((t) => t.description, 'description', tReason),
        )));
      });
    });

    group('error handling', () {
      test('should return failure when transaction repository fails', () async {
        // arrange
        const params = RequestLoanParams(
          userId: tUserId,
          fundId: tFundId,
          amount: tAmount,
          reason: tReason,
        );

        const eligibilityResult = LoanEligibilityResult(
          isEligible: true,
          consecutiveMonthsContributed: 3,
          requiredMonths: 3,
        );

        const tFailure = ServerFailure('Failed to create transaction');

        when(mockCheckLoanEligibilityUseCase(
          uid: tUserId,
          fundId: tFundId,
        )).thenAnswer((_) async => const Right(eligibilityResult));

        when(mockTransactionRepository.createTransaction(any))
            .thenAnswer((_) async => const Left(tFailure));

        // act
        final result = await useCase(params);

        // assert
        expect(result, const Left(tFailure));
        verify(mockCheckLoanEligibilityUseCase(uid: tUserId, fundId: tFundId));
        verify(mockTransactionRepository.createTransaction(any));
        verifyNoMoreInteractions(mockCheckLoanEligibilityUseCase);
        verifyNoMoreInteractions(mockTransactionRepository);
      });

      test('should return GeneralFailure when an unexpected error occurs', () async {
        // arrange
        const params = RequestLoanParams(
          userId: tUserId,
          fundId: tFundId,
          amount: tAmount,
          reason: tReason,
        );

        when(mockCheckLoanEligibilityUseCase(
          uid: tUserId,
          fundId: tFundId,
        )).thenThrow(Exception('Unexpected error'));

        // act
        final result = await useCase(params);

        // assert
        expect(result, isA<Left<Failure, String>>());
        verify(mockCheckLoanEligibilityUseCase(uid: tUserId, fundId: tFundId));
        verifyNoMoreInteractions(mockCheckLoanEligibilityUseCase);
        verifyZeroInteractions(mockTransactionRepository);
      });
    });

    group('edge cases', () {
      test('should handle very large loan amounts', () async {
        // arrange
        const params = RequestLoanParams(
          userId: tUserId,
          fundId: tFundId,
          amount: 1000000.0,
          reason: tReason,
        );

        const eligibilityResult = LoanEligibilityResult(
          isEligible: true,
          consecutiveMonthsContributed: 3,
          requiredMonths: 3,
        );

        when(mockCheckLoanEligibilityUseCase(
          uid: tUserId,
          fundId: tFundId,
        )).thenAnswer((_) async => const Right(eligibilityResult));

        when(mockTransactionRepository.createTransaction(any))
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

        verify(mockTransactionRepository.createTransaction(argThat(
          isA<TransactionModel>()
              .having((t) => t.amount, 'amount', 1000000.0),
        )));
      });

      test('should handle very small loan amounts', () async {
        // arrange
        const params = RequestLoanParams(
          userId: tUserId,
          fundId: tFundId,
          amount: 0.01,
          reason: tReason,
        );

        const eligibilityResult = LoanEligibilityResult(
          isEligible: true,
          consecutiveMonthsContributed: 3,
          requiredMonths: 3,
        );

        when(mockCheckLoanEligibilityUseCase(
          uid: tUserId,
          fundId: tFundId,
        )).thenAnswer((_) async => const Right(eligibilityResult));

        when(mockTransactionRepository.createTransaction(any))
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

        verify(mockTransactionRepository.createTransaction(argThat(
          isA<TransactionModel>()
              .having((t) => t.amount, 'amount', 0.01),
        )));
      });

      test('should handle long reason text', () async {
        // arrange
        const longReason = 'This is a very long reason for the loan request that '
            'provides detailed information about why the user needs the money. '
            'It includes multiple sentences and should be stored correctly in the '
            'transaction description field without any issues or truncation.';

        const params = RequestLoanParams(
          userId: tUserId,
          fundId: tFundId,
          amount: tAmount,
          reason: longReason,
        );

        const eligibilityResult = LoanEligibilityResult(
          isEligible: true,
          consecutiveMonthsContributed: 3,
          requiredMonths: 3,
        );

        when(mockCheckLoanEligibilityUseCase(
          uid: tUserId,
          fundId: tFundId,
        )).thenAnswer((_) async => const Right(eligibilityResult));

        when(mockTransactionRepository.createTransaction(any))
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

        verify(mockTransactionRepository.createTransaction(argThat(
          isA<TransactionModel>()
              .having((t) => t.description, 'description', longReason),
        )));
      });
    });
  });
}
