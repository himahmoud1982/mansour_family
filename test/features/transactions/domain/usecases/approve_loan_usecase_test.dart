import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:mansour_family/core/error/failures.dart';
import 'package:mansour_family/features/funds/data/models/fund_model.dart';
import 'package:mansour_family/features/funds/data/models/wallet_model.dart';
import 'package:mansour_family/features/funds/domain/repositories/fund_repository.dart';
import 'package:mansour_family/features/transactions/data/models/transaction_model.dart';
import 'package:mansour_family/features/transactions/domain/repositories/transaction_repository.dart';
import 'package:mansour_family/features/transactions/domain/usecases/approve_loan_usecase.dart';

@GenerateMocks([TransactionRepository, FundRepository])
import 'approve_loan_usecase_test.mocks.dart';

void main() {
  // Provide dummy values for Mockito
  setUpAll(() {
    // Provide dummy for Either<Failure, void>
    provideDummy<Either<Failure, void>>(
      const Right(null),
    );

    // Provide dummy for Either<Failure, TransactionModel>
    provideDummy<Either<Failure, TransactionModel>>(
      Right(TransactionModel(
        transactionId: 'tx123',
        type: TransactionType.loanRequest,
        amount: 1000.0,
        status: TransactionStatus.pending,
        relatedUsers: ['user123'],
        performedBy: 'user123',
        fundId: 'fund456',
        createdAt: DateTime(2026, 1, 1),
        updatedAt: DateTime(2026, 1, 1),
      )),
    );

    // Provide dummy for Either<Failure, FundModel>
    provideDummy<Either<Failure, FundModel>>(
      Right(FundModel(
        fundId: 'fund456',
        details: FundDetailsModel(
          name: MultilingualNameModel(ar: 'صندوق الأسرة', en: 'Family Fund'),
          description: 'Test fund',
        ),
        config: const FundConfig(canLend: true),
        rules: const FundRulesModel(monthlyFee: 50.0),
        financials: const FundFinancialsModel(totalBalance: 10000.0),
      )),
    );
  });

  late ApproveLoanUseCase useCase;
  late MockTransactionRepository mockTransactionRepository;
  late MockFundRepository mockFundRepository;

  setUp(() {
    mockTransactionRepository = MockTransactionRepository();
    mockFundRepository = MockFundRepository();
    useCase = ApproveLoanUseCase(
      mockTransactionRepository,
      mockFundRepository,
    );
  });

  group('ApproveLoanUseCase', () {
    const tTransactionId = 'tx789';
    const tAdminId = 'admin123';
    const tUserId = 'user123';
    const tFundId = 'fund456';
    const tAmount = 1200.0;
    const tReason = 'Medical emergency';

    final tLoanRequestTransaction = TransactionModel(
      transactionId: tTransactionId,
      type: TransactionType.loanRequest,
      amount: tAmount,
      status: TransactionStatus.pending,
      relatedUsers: [tUserId],
      performedBy: tUserId,
      fundId: tFundId,
      description: tReason,
      createdAt: DateTime(2026, 2, 1),
      updatedAt: DateTime(2026, 2, 1),
    );

    final tFund = FundModel(
      fundId: tFundId,
      details: FundDetailsModel(
        name: MultilingualNameModel(ar: 'صندوق الأسرة', en: 'Family Fund'),
        description: 'Test fund',
      ),
      config: const FundConfig(canLend: true),
      rules: const FundRulesModel(monthlyFee: 50.0),
      financials: const FundFinancialsModel(totalBalance: 10000.0),
    );

    group('validation', () {
      test('should return ValidationFailure when transactionId is empty', () async {
        // arrange
        const params = ApproveLoanParams(
          transactionId: '',
          adminId: tAdminId,
        );

        // act
        final result = await useCase(params);

        // assert
        expect(result, const Left(ValidationFailure('معرف المعاملة لا يمكن أن يكون فارغاً')));
        verifyZeroInteractions(mockTransactionRepository);
        verifyZeroInteractions(mockFundRepository);
      });

      test('should return ValidationFailure when adminId is empty', () async {
        // arrange
        const params = ApproveLoanParams(
          transactionId: tTransactionId,
          adminId: '',
        );

        // act
        final result = await useCase(params);

        // assert
        expect(result, const Left(ValidationFailure('معرف المسؤول لا يمكن أن يكون فارغاً')));
        verifyZeroInteractions(mockTransactionRepository);
        verifyZeroInteractions(mockFundRepository);
      });
    });

    group('transaction validation', () {
      test('should return ValidationFailure when transaction is not found', () async {
        // arrange
        const params = ApproveLoanParams(
          transactionId: tTransactionId,
          adminId: tAdminId,
        );

        when(mockTransactionRepository.getTransactionById(tTransactionId))
            .thenAnswer((_) async => const Left(NotFoundFailure('Transaction not found')));

        // act
        final result = await useCase(params);

        // assert
        expect(result, const Left(NotFoundFailure('Transaction not found')));
        verify(mockTransactionRepository.getTransactionById(tTransactionId));
        verifyNoMoreInteractions(mockTransactionRepository);
        verifyZeroInteractions(mockFundRepository);
      });

      test('should return ValidationFailure when transaction is not a loan request', () async {
        // arrange
        const params = ApproveLoanParams(
          transactionId: tTransactionId,
          adminId: tAdminId,
        );

        final depositTransaction = TransactionModel(
          transactionId: tTransactionId,
          type: TransactionType.deposit,
          amount: tAmount,
          status: TransactionStatus.pending,
          relatedUsers: [tUserId],
          performedBy: tUserId,
          fundId: tFundId,
          createdAt: DateTime(2026, 2, 1),
          updatedAt: DateTime(2026, 2, 1),
        );

        when(mockTransactionRepository.getTransactionById(tTransactionId))
            .thenAnswer((_) async => Right(depositTransaction));

        // act
        final result = await useCase(params);

        // assert
        expect(result, const Left(ValidationFailure('هذه المعاملة ليست طلب قرض')));
        verify(mockTransactionRepository.getTransactionById(tTransactionId));
        verifyNoMoreInteractions(mockTransactionRepository);
        verifyZeroInteractions(mockFundRepository);
      });

      test('should return ValidationFailure when transaction is not pending', () async {
        // arrange
        const params = ApproveLoanParams(
          transactionId: tTransactionId,
          adminId: tAdminId,
        );

        final approvedTransaction = TransactionModel(
          transactionId: tTransactionId,
          type: TransactionType.loanRequest,
          amount: tAmount,
          status: TransactionStatus.approved,
          relatedUsers: [tUserId],
          performedBy: tUserId,
          fundId: tFundId,
          createdAt: DateTime(2026, 2, 1),
          updatedAt: DateTime(2026, 2, 1),
        );

        when(mockTransactionRepository.getTransactionById(tTransactionId))
            .thenAnswer((_) async => Right(approvedTransaction));

        // act
        final result = await useCase(params);

        // assert
        expect(result, const Left(ValidationFailure('طلب القرض ليس في حالة انتظار')));
        verify(mockTransactionRepository.getTransactionById(tTransactionId));
        verifyNoMoreInteractions(mockTransactionRepository);
        verifyZeroInteractions(mockFundRepository);
      });

      test('should return ValidationFailure when fundId is null', () async {
        // arrange
        const params = ApproveLoanParams(
          transactionId: tTransactionId,
          adminId: tAdminId,
        );

        final transactionWithoutFund = TransactionModel(
          transactionId: tTransactionId,
          type: TransactionType.loanRequest,
          amount: tAmount,
          status: TransactionStatus.pending,
          relatedUsers: [tUserId],
          performedBy: tUserId,
          fundId: null,
          createdAt: DateTime(2026, 2, 1),
          updatedAt: DateTime(2026, 2, 1),
        );

        when(mockTransactionRepository.getTransactionById(tTransactionId))
            .thenAnswer((_) async => Right(transactionWithoutFund));

        // act
        final result = await useCase(params);

        // assert
        expect(result, const Left(ValidationFailure('طلب القرض غير مرتبط بصندوق')));
        verify(mockTransactionRepository.getTransactionById(tTransactionId));
        verifyNoMoreInteractions(mockTransactionRepository);
        verifyZeroInteractions(mockFundRepository);
      });

      test('should return ValidationFailure when fundId is empty', () async {
        // arrange
        const params = ApproveLoanParams(
          transactionId: tTransactionId,
          adminId: tAdminId,
        );

        final transactionWithEmptyFund = TransactionModel(
          transactionId: tTransactionId,
          type: TransactionType.loanRequest,
          amount: tAmount,
          status: TransactionStatus.pending,
          relatedUsers: [tUserId],
          performedBy: tUserId,
          fundId: '',
          createdAt: DateTime(2026, 2, 1),
          updatedAt: DateTime(2026, 2, 1),
        );

        when(mockTransactionRepository.getTransactionById(tTransactionId))
            .thenAnswer((_) async => Right(transactionWithEmptyFund));

        // act
        final result = await useCase(params);

        // assert
        expect(result, const Left(ValidationFailure('طلب القرض غير مرتبط بصندوق')));
        verify(mockTransactionRepository.getTransactionById(tTransactionId));
        verifyNoMoreInteractions(mockTransactionRepository);
        verifyZeroInteractions(mockFundRepository);
      });
    });

    group('fund validation', () {
      test('should return failure when fund is not found', () async {
        // arrange
        const params = ApproveLoanParams(
          transactionId: tTransactionId,
          adminId: tAdminId,
        );

        when(mockTransactionRepository.getTransactionById(tTransactionId))
            .thenAnswer((_) async => Right(tLoanRequestTransaction));

        when(mockFundRepository.getFundById(tFundId))
            .thenAnswer((_) async => const Left(NotFoundFailure('Fund not found')));

        // act
        final result = await useCase(params);

        // assert
        expect(result, const Left(NotFoundFailure('Fund not found')));
        verify(mockTransactionRepository.getTransactionById(tTransactionId));
        verify(mockFundRepository.getFundById(tFundId));
        verifyNoMoreInteractions(mockTransactionRepository);
        verifyNoMoreInteractions(mockFundRepository);
      });
    });

    group('success scenarios', () {
      test('should approve loan and create 12-month schedule by default', () async {
        // arrange
        const params = ApproveLoanParams(
          transactionId: tTransactionId,
          adminId: tAdminId,
        );

        when(mockTransactionRepository.getTransactionById(tTransactionId))
            .thenAnswer((_) async => Right(tLoanRequestTransaction));

        when(mockFundRepository.getFundById(tFundId))
            .thenAnswer((_) async => Right(tFund));

        when(mockTransactionRepository.approveLoanWithSchedule(
          transactionId: tTransactionId,
          adminId: tAdminId,
          loanSchedule: anyNamed('loanSchedule'),
        )).thenAnswer((_) async => const Right(null));

        // act
        final result = await useCase(params);

        // assert
        result.fold(
          (failure) => fail('Should return Right'),
          (_) {
            // Success
          },
        );

        verify(mockTransactionRepository.getTransactionById(tTransactionId));
        verify(mockFundRepository.getFundById(tFundId));
        verify(mockTransactionRepository.approveLoanWithSchedule(
          transactionId: tTransactionId,
          adminId: tAdminId,
          loanSchedule: argThat(
            isA<List<LoanScheduleItemModel>>()
                .having((s) => s.length, 'schedule length', 12)
                .having((s) => s.first.amount, 'first installment amount', tAmount / 12)
                .having((s) => s.first.isPaid, 'first installment paid', false),
          ),
        ));
        verifyNoMoreInteractions(mockTransactionRepository);
        verifyNoMoreInteractions(mockFundRepository);
      });

      test('should create correct due dates for loan schedule', () async {
        // arrange
        const params = ApproveLoanParams(
          transactionId: tTransactionId,
          adminId: tAdminId,
        );

        final startDate = DateTime(2026, 2, 15);

        final loanRequestWithDate = TransactionModel(
          transactionId: tTransactionId,
          type: TransactionType.loanRequest,
          amount: tAmount,
          status: TransactionStatus.pending,
          relatedUsers: [tUserId],
          performedBy: tUserId,
          fundId: tFundId,
          createdAt: startDate,
          updatedAt: startDate,
        );

        when(mockTransactionRepository.getTransactionById(tTransactionId))
            .thenAnswer((_) async => Right(loanRequestWithDate));

        when(mockFundRepository.getFundById(tFundId))
            .thenAnswer((_) async => Right(tFund));

        when(mockTransactionRepository.approveLoanWithSchedule(
          transactionId: tTransactionId,
          adminId: tAdminId,
          loanSchedule: anyNamed('loanSchedule'),
        )).thenAnswer((_) async => const Right(null));

        // act
        final result = await useCase(params);

        // assert
        result.fold(
          (failure) => fail('Should return Right'),
          (_) {
            // Success
          },
        );

        verify(mockTransactionRepository.approveLoanWithSchedule(
          transactionId: tTransactionId,
          adminId: tAdminId,
          loanSchedule: argThat(
            isA<List<LoanScheduleItemModel>>()
                .having((s) => s[0].dueDate, 'first due date', DateTime(2026, 3, 15))
                .having((s) => s[1].dueDate, 'second due date', DateTime(2026, 4, 15))
                .having((s) => s[11].dueDate, 'last due date', DateTime(2027, 2, 15)),
          ),
        ));
      });

      test('should handle year boundary in loan schedule', () async {
        // arrange
        const params = ApproveLoanParams(
          transactionId: tTransactionId,
          adminId: tAdminId,
        );

        final startDate = DateTime(2026, 11, 15);

        final loanRequestWithDate = TransactionModel(
          transactionId: tTransactionId,
          type: TransactionType.loanRequest,
          amount: tAmount,
          status: TransactionStatus.pending,
          relatedUsers: [tUserId],
          performedBy: tUserId,
          fundId: tFundId,
          createdAt: startDate,
          updatedAt: startDate,
        );

        when(mockTransactionRepository.getTransactionById(tTransactionId))
            .thenAnswer((_) async => Right(loanRequestWithDate));

        when(mockFundRepository.getFundById(tFundId))
            .thenAnswer((_) async => Right(tFund));

        when(mockTransactionRepository.approveLoanWithSchedule(
          transactionId: tTransactionId,
          adminId: tAdminId,
          loanSchedule: anyNamed('loanSchedule'),
        )).thenAnswer((_) async => const Right(null));

        // act
        final result = await useCase(params);

        // assert
        result.fold(
          (failure) => fail('Should return Right'),
          (_) {
            // Success
          },
        );

        verify(mockTransactionRepository.approveLoanWithSchedule(
          transactionId: tTransactionId,
          adminId: tAdminId,
          loanSchedule: argThat(
            isA<List<LoanScheduleItemModel>>()
                .having((s) => s[0].dueDate, 'first due date', DateTime(2026, 12, 15))
                .having((s) => s[1].dueDate, 'second due date', DateTime(2027, 1, 15))
                .having((s) => s[2].dueDate, 'third due date', DateTime(2027, 2, 15)),
          ),
        ));
      });
    });

    group('error handling', () {
      test('should return failure when approveLoanWithSchedule fails', () async {
        // arrange
        const params = ApproveLoanParams(
          transactionId: tTransactionId,
          adminId: tAdminId,
        );

        const tFailure = ServerFailure('Failed to approve loan');

        when(mockTransactionRepository.getTransactionById(tTransactionId))
            .thenAnswer((_) async => Right(tLoanRequestTransaction));

        when(mockFundRepository.getFundById(tFundId))
            .thenAnswer((_) async => Right(tFund));

        when(mockTransactionRepository.approveLoanWithSchedule(
          transactionId: tTransactionId,
          adminId: tAdminId,
          loanSchedule: anyNamed('loanSchedule'),
        )).thenAnswer((_) async => const Left(tFailure));

        // act
        final result = await useCase(params);

        // assert
        expect(result, const Left(tFailure));
        verify(mockTransactionRepository.getTransactionById(tTransactionId));
        verify(mockFundRepository.getFundById(tFundId));
        verify(mockTransactionRepository.approveLoanWithSchedule(
          transactionId: tTransactionId,
          adminId: tAdminId,
          loanSchedule: anyNamed('loanSchedule'),
        ));
        verifyNoMoreInteractions(mockTransactionRepository);
        verifyNoMoreInteractions(mockFundRepository);
      });

      test('should return GeneralFailure when an unexpected error occurs', () async {
        // arrange
        const params = ApproveLoanParams(
          transactionId: tTransactionId,
          adminId: tAdminId,
        );

        when(mockTransactionRepository.getTransactionById(tTransactionId))
            .thenThrow(Exception('Unexpected error'));

        // act
        final result = await useCase(params);

        // assert
        expect(result, isA<Left<Failure, void>>());
        verify(mockTransactionRepository.getTransactionById(tTransactionId));
        verifyNoMoreInteractions(mockTransactionRepository);
        verifyZeroInteractions(mockFundRepository);
      });
    });

    group('edge cases', () {
      test('should handle very large loan amounts', () async {
        // arrange
        const params = ApproveLoanParams(
          transactionId: tTransactionId,
          adminId: tAdminId,
        );

        final largeLoanTransaction = TransactionModel(
          transactionId: tTransactionId,
          type: TransactionType.loanRequest,
          amount: 1000000.0,
          status: TransactionStatus.pending,
          relatedUsers: [tUserId],
          performedBy: tUserId,
          fundId: tFundId,
          createdAt: DateTime(2026, 2, 1),
          updatedAt: DateTime(2026, 2, 1),
        );

        when(mockTransactionRepository.getTransactionById(tTransactionId))
            .thenAnswer((_) async => Right(largeLoanTransaction));

        when(mockFundRepository.getFundById(tFundId))
            .thenAnswer((_) async => Right(tFund));

        when(mockTransactionRepository.approveLoanWithSchedule(
          transactionId: tTransactionId,
          adminId: tAdminId,
          loanSchedule: anyNamed('loanSchedule'),
        )).thenAnswer((_) async => const Right(null));

        // act
        final result = await useCase(params);

        // assert
        result.fold(
          (failure) => fail('Should return Right'),
          (_) {
            // Success
          },
        );

        verify(mockTransactionRepository.approveLoanWithSchedule(
          transactionId: tTransactionId,
          adminId: tAdminId,
          loanSchedule: argThat(
            isA<List<LoanScheduleItemModel>>()
                .having((s) => s.first.amount, 'first installment amount', 1000000.0 / 12),
          ),
        ));
      });

      test('should handle very small loan amounts', () async {
        // arrange
        const params = ApproveLoanParams(
          transactionId: tTransactionId,
          adminId: tAdminId,
        );

        final smallLoanTransaction = TransactionModel(
          transactionId: tTransactionId,
          type: TransactionType.loanRequest,
          amount: 12.0,
          status: TransactionStatus.pending,
          relatedUsers: [tUserId],
          performedBy: tUserId,
          fundId: tFundId,
          createdAt: DateTime(2026, 2, 1),
          updatedAt: DateTime(2026, 2, 1),
        );

        when(mockTransactionRepository.getTransactionById(tTransactionId))
            .thenAnswer((_) async => Right(smallLoanTransaction));

        when(mockFundRepository.getFundById(tFundId))
            .thenAnswer((_) async => Right(tFund));

        when(mockTransactionRepository.approveLoanWithSchedule(
          transactionId: tTransactionId,
          adminId: tAdminId,
          loanSchedule: anyNamed('loanSchedule'),
        )).thenAnswer((_) async => const Right(null));

        // act
        final result = await useCase(params);

        // assert
        result.fold(
          (failure) => fail('Should return Right'),
          (_) {
            // Success
          },
        );

        verify(mockTransactionRepository.approveLoanWithSchedule(
          transactionId: tTransactionId,
          adminId: tAdminId,
          loanSchedule: argThat(
            isA<List<LoanScheduleItemModel>>()
                .having((s) => s.first.amount, 'first installment amount', 1.0),
          ),
        ));
      });
    });
  });
}
