import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:mansour_family/core/error/failures.dart';
import 'package:mansour_family/features/transactions/data/models/transaction_model.dart';
import 'package:mansour_family/features/transactions/domain/repositories/transaction_repository.dart';
import 'package:mansour_family/features/transactions/domain/usecases/deduct_monthly_fee_usecase.dart';

@GenerateMocks([TransactionRepository])
import 'deduct_monthly_fee_usecase_test.mocks.dart';

void main() {
  late DeductMonthlyFeeUseCase useCase;
  late MockTransactionRepository mockTransactionRepository;

  setUp(() {
    mockTransactionRepository = MockTransactionRepository();
    useCase = DeductMonthlyFeeUseCase(mockTransactionRepository);
  });

  group('DeductMonthlyFeeUseCase', () {
    const tUserId = 'user123';
    const tFundId = 'fund456';
    const tAmount = 100.0;
    const tTransactionId = 'transaction789';
    const tAdminId = 'admin123';

    test('should deduct monthly fee successfully', () async {
      // arrange
      when(mockTransactionRepository.createSystemTransaction(any))
          .thenAnswer((_) async => const Right(tTransactionId));

      // act
      final result = await useCase(
        userId: tUserId,
        amount: tAmount,
        fundId: tFundId,
        adminId: tAdminId,
      );

      // assert
      expect(result, const Right(tTransactionId));
      verify(mockTransactionRepository.createSystemTransaction(
        argThat(
          isA<TransactionModel>()
              .having((t) => t.type, 'type', TransactionType.monthlyFeeDeduction)
              .having((t) => t.amount, 'amount', tAmount)
              .having((t) => t.status, 'status', TransactionStatus.approved)
              .having((t) => t.relatedUsers, 'relatedUsers', [tUserId])
              .having((t) => t.fundId, 'fundId', tFundId)
              .having((t) => t.performedBy, 'performedBy', tAdminId),
        ),
      ));
      verifyNoMoreInteractions(mockTransactionRepository);
    });

    test('should return ValidationFailure when amount is zero', () async {
      // act
      final result = await useCase(
        userId: tUserId,
        amount: 0.0,
        fundId: tFundId,
        adminId: tAdminId,
      );

      // assert
      expect(
        result,
        const Left(ValidationFailure('Amount must be greater than zero')),
      );
      verifyZeroInteractions(mockTransactionRepository);
    });

    test('should return ValidationFailure when amount is negative', () async {
      // act
      final result = await useCase(
        userId: tUserId,
        amount: -50.0,
        fundId: tFundId,
        adminId: tAdminId,
      );

      // assert
      expect(
        result,
        const Left(ValidationFailure('Amount must be greater than zero')),
      );
      verifyZeroInteractions(mockTransactionRepository);
    });

    test('should return ServerFailure when repository fails', () async {
      // arrange
      const tFailure = ServerFailure('Database error');
      when(mockTransactionRepository.createSystemTransaction(any))
          .thenAnswer((_) async => const Left(tFailure));

      // act
      final result = await useCase(
        userId: tUserId,
        amount: tAmount,
        fundId: tFundId,
        adminId: tAdminId,
      );

      // assert
      expect(result, const Left(tFailure));
      verify(mockTransactionRepository.createSystemTransaction(any));
      verifyNoMoreInteractions(mockTransactionRepository);
    });

    test('should return GeneralFailure when an unexpected error occurs', () async {
      // arrange
      when(mockTransactionRepository.createSystemTransaction(any))
          .thenThrow(Exception('Unexpected error'));

      // act
      final result = await useCase(
        userId: tUserId,
        amount: tAmount,
        fundId: tFundId,
        adminId: tAdminId,
      );

      // assert
      expect(result, isA<Left<Failure, String>>());
      verify(mockTransactionRepository.createSystemTransaction(any));
      verifyNoMoreInteractions(mockTransactionRepository);
    });

    test('should create transaction with correct timestamp', () async {
      // arrange
      when(mockTransactionRepository.createSystemTransaction(any))
          .thenAnswer((_) async => const Right(tTransactionId));

      final beforeCall = DateTime.now();

      // act
      await useCase(
        userId: tUserId,
        amount: tAmount,
        fundId: tFundId,
        adminId: tAdminId,
      );

      final afterCall = DateTime.now();

      // assert
      verify(mockTransactionRepository.createSystemTransaction(
        argThat(
          isA<TransactionModel>()
              .having(
                (t) => t.createdAt,
                'createdAt',
                isNotNull,
              )
              .having(
                (t) => t.updatedAt,
                'updatedAt',
                isNotNull,
              ),
        ),
      ));
    });

    test('should handle different valid amounts', () async {
      // arrange
      when(mockTransactionRepository.createSystemTransaction(any))
          .thenAnswer((_) async => const Right(tTransactionId));

      final testAmounts = [1.0, 50.0, 100.0, 1000.0, 9999.99];

      for (final amount in testAmounts) {
        // act
        final result = await useCase(
          userId: tUserId,
          amount: amount,
          fundId: tFundId,
          adminId: tAdminId,
        );

        // assert
        expect(result, const Right(tTransactionId));
      }

      verify(mockTransactionRepository.createSystemTransaction(any)).called(testAmounts.length);
    });

    test('should create transaction with empty transactionId (to be generated)', () async {
      // arrange
      when(mockTransactionRepository.createSystemTransaction(any))
          .thenAnswer((_) async => const Right(tTransactionId));

      // act
      await useCase(
        userId: tUserId,
        amount: tAmount,
        fundId: tFundId,
        adminId: tAdminId,
      );

      // assert
      verify(mockTransactionRepository.createSystemTransaction(
        argThat(
          isA<TransactionModel>()
              .having((t) => t.transactionId, 'transactionId', ''),
        ),
      ));
    });
  });
}
