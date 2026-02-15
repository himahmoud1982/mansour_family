import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:mansour_family/core/error/failures.dart';
import 'package:mansour_family/features/transactions/data/models/transaction_model.dart';
import 'package:mansour_family/features/transactions/domain/repositories/transaction_repository.dart';
import 'package:mansour_family/features/transactions/domain/usecases/process_transaction_usecase.dart';
import 'package:mansour_family/features/transactions/domain/usecases/approve_transaction_usecase.dart';
import 'package:mansour_family/features/transactions/domain/usecases/reject_transaction_usecase.dart';
import 'package:mansour_family/features/transactions/domain/usecases/request_loan_usecase.dart';
import 'package:mansour_family/features/transactions/domain/usecases/repay_loan_usecase.dart';
import 'package:mansour_family/features/transactions/presentation/providers/transaction_provider.dart';
import 'package:riverpod/riverpod.dart';

@GenerateMocks([
  TransactionRepository,
  ProcessTransactionUseCase,
  ApproveTransactionUseCase,
  RejectTransactionUseCase,
  RequestLoanUseCase,
  RepayLoanUseCase,
])
import 'transaction_notifier_test.mocks.dart';

void main() {
  // Provide dummy values for Mockito
  setUpAll(() {
    // Provide dummy for Either<Failure, String>
    provideDummy<Either<Failure, String>>(
      const Right(''),
    );
    
    // Provide dummy for Either<Failure, void>
    provideDummy<Either<Failure, void>>(
      const Right(null),
    );
  });

  late MockTransactionRepository mockTransactionRepository;
  late MockProcessTransactionUseCase mockProcessTransactionUseCase;
  late MockApproveTransactionUseCase mockApproveTransactionUseCase;
  late MockRejectTransactionUseCase mockRejectTransactionUseCase;
  late MockRequestLoanUseCase mockRequestLoanUseCase;
  late MockRepayLoanUseCase mockRepayLoanUseCase;
  late ProviderContainer container;

  setUp(() {
    mockTransactionRepository = MockTransactionRepository();
    mockProcessTransactionUseCase = MockProcessTransactionUseCase();
    mockApproveTransactionUseCase = MockApproveTransactionUseCase();
    mockRejectTransactionUseCase = MockRejectTransactionUseCase();
    mockRequestLoanUseCase = MockRequestLoanUseCase();
    mockRepayLoanUseCase = MockRepayLoanUseCase();

    container = ProviderContainer(
      overrides: [
        transactionRepositoryProvider.overrideWithValue(mockTransactionRepository),
        processTransactionUseCaseProvider.overrideWithValue(mockProcessTransactionUseCase),
        approveTransactionUseCaseProvider.overrideWithValue(mockApproveTransactionUseCase),
        rejectTransactionUseCaseProvider.overrideWithValue(mockRejectTransactionUseCase),
        requestLoanUseCaseProvider.overrideWithValue(mockRequestLoanUseCase),
        repayLoanUseCaseProvider.overrideWithValue(mockRepayLoanUseCase),
      ],
    );
  });

  tearDown(() {
    container.dispose();
  });

  group('TransactionNotifier', () {
    late TransactionNotifier notifier;

    setUp(() {
      notifier = container.read(transactionNotifierProvider.notifier);
    });

    group('processTransaction', () {
      const tParams = TransactionParams(
        amount: 100.0,
        type: TransactionType.deposit,
        userId: 'user123',
        fundId: 'fund123',
        description: 'Test deposit',
      );

      test('should call ProcessTransactionUseCase and return transaction ID on success', () async {
        // arrange
        when(mockProcessTransactionUseCase(any))
            .thenAnswer((_) async => const Right('transaction123'));

        // act
        final result = await notifier.processTransaction(tParams);

        // assert
        expect(result, 'transaction123');
        verify(mockProcessTransactionUseCase(tParams));
        verifyNoMoreInteractions(mockProcessTransactionUseCase);
      });

      test('should return null and set error state on failure', () async {
        // arrange
        when(mockProcessTransactionUseCase(any))
            .thenAnswer((_) async => const Left(ValidationFailure('Invalid amount')));

        // act
        final result = await notifier.processTransaction(tParams);

        // assert
        expect(result, isNull);
        verify(mockProcessTransactionUseCase(tParams));
        verifyNoMoreInteractions(mockProcessTransactionUseCase);
      });
    });

    group('requestLoan', () {
      const tParams = RequestLoanParams(
        userId: 'user123',
        fundId: 'fund123',
        amount: 500.0,
        reason: 'Emergency',
      );

      test('should call RequestLoanUseCase and return transaction ID on success', () async {
        // arrange
        when(mockRequestLoanUseCase(any))
            .thenAnswer((_) async => const Right('loan123'));

        // act
        final result = await notifier.requestLoan(tParams);

        // assert
        expect(result, 'loan123');
        verify(mockRequestLoanUseCase(tParams));
        verifyNoMoreInteractions(mockRequestLoanUseCase);
      });

      test('should return null and set error state on failure', () async {
        // arrange
        when(mockRequestLoanUseCase(any))
            .thenAnswer((_) async => const Left(ValidationFailure('Not eligible for loan')));

        // act
        final result = await notifier.requestLoan(tParams);

        // assert
        expect(result, isNull);
        verify(mockRequestLoanUseCase(tParams));
        verifyNoMoreInteractions(mockRequestLoanUseCase);
      });
    });

    group('repayLoan', () {
      const tParams = RepayLoanParams(
        userId: 'user123',
        amount: 200.0,
        fundId: 'fund123',
      );

      test('should call RepayLoanUseCase and return transaction ID on success', () async {
        // arrange
        when(mockRepayLoanUseCase(any))
            .thenAnswer((_) async => const Right('repayment123'));

        // act
        final result = await notifier.repayLoan(tParams);

        // assert
        expect(result, 'repayment123');
        verify(mockRepayLoanUseCase(tParams));
        verifyNoMoreInteractions(mockRepayLoanUseCase);
      });

      test('should return null and set error state on failure', () async {
        // arrange
        when(mockRepayLoanUseCase(any))
            .thenAnswer((_) async => const Left(ValidationFailure('Invalid repayment amount')));

        // act
        final result = await notifier.repayLoan(tParams);

        // assert
        expect(result, isNull);
        verify(mockRepayLoanUseCase(tParams));
        verifyNoMoreInteractions(mockRepayLoanUseCase);
      });
    });

    group('approveTransaction', () {
      const tTransactionId = 'transaction123';
      const tAdminId = 'admin123';

      test('should call ApproveTransactionUseCase and return true on success', () async {
        // arrange
        when(mockApproveTransactionUseCase(any))
            .thenAnswer((_) async => const Right(null));

        // act
        final result = await notifier.approveTransaction(
          transactionId: tTransactionId,
          adminId: tAdminId,
        );

        // assert
        expect(result, true);
        verify(mockApproveTransactionUseCase(
          const ApproveTransactionParams(
            transactionId: tTransactionId,
            adminId: tAdminId,
          ),
        ));
        verifyNoMoreInteractions(mockApproveTransactionUseCase);
      });

      test('should return false and set error state on failure', () async {
        // arrange
        when(mockApproveTransactionUseCase(any))
            .thenAnswer((_) async => const Left(ValidationFailure('Transaction not found')));

        // act
        final result = await notifier.approveTransaction(
          transactionId: tTransactionId,
          adminId: tAdminId,
        );

        // assert
        expect(result, false);
        verify(mockApproveTransactionUseCase(
          const ApproveTransactionParams(
            transactionId: tTransactionId,
            adminId: tAdminId,
          ),
        ));
        verifyNoMoreInteractions(mockApproveTransactionUseCase);
      });
    });

    group('rejectTransaction', () {
      const tTransactionId = 'transaction123';
      const tAdminId = 'admin123';
      const tReason = 'Invalid proof';

      test('should call RejectTransactionUseCase and return true on success', () async {
        // arrange
        when(mockRejectTransactionUseCase(any))
            .thenAnswer((_) async => const Right(null));

        // act
        final result = await notifier.rejectTransaction(
          transactionId: tTransactionId,
          adminId: tAdminId,
          reason: tReason,
        );

        // assert
        expect(result, true);
        verify(mockRejectTransactionUseCase(
          const RejectTransactionParams(
            transactionId: tTransactionId,
            adminId: tAdminId,
            reason: tReason,
          ),
        ));
        verifyNoMoreInteractions(mockRejectTransactionUseCase);
      });

      test('should return false and set error state on failure', () async {
        // arrange
        when(mockRejectTransactionUseCase(any))
            .thenAnswer((_) async => const Left(ValidationFailure('Transaction not found')));

        // act
        final result = await notifier.rejectTransaction(
          transactionId: tTransactionId,
          adminId: tAdminId,
          reason: tReason,
        );

        // assert
        expect(result, false);
        verify(mockRejectTransactionUseCase(
          const RejectTransactionParams(
            transactionId: tTransactionId,
            adminId: tAdminId,
            reason: tReason,
          ),
        ));
        verifyNoMoreInteractions(mockRejectTransactionUseCase);
      });
    });
  });
}
