import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:mansour_family/core/error/failures.dart';
import 'package:mansour_family/features/funds/data/models/fund_model.dart';
import 'package:mansour_family/features/user/data/models/multilingual_name_model.dart';
import 'package:mansour_family/features/funds/domain/repositories/fund_repository.dart';
import 'package:mansour_family/features/transactions/data/models/transaction_model.dart';
import 'package:mansour_family/features/transactions/domain/repositories/transaction_repository.dart';
import 'package:mansour_family/features/transactions/domain/usecases/check_loan_eligibility_usecase.dart';

@GenerateMocks([TransactionRepository, FundRepository])
import 'check_loan_eligibility_usecase_test.mocks.dart';

void main() {
  // Provide dummy values for Mockito
  setUpAll(() {
    // Provide dummy for Either<Failure, List<TransactionModel>>
    provideDummy<Either<Failure, List<TransactionModel>>>(
      const Right([]),
    );
    
    // Provide dummy for Either<Failure, FundModel>
    provideDummy<Either<Failure, FundModel>>(
      Right(FundModel(
        fundId: 'dummy',
        details: const FundDetailsModel(
          name: MultilingualNameModel(ar: 'dummy', en: 'dummy'),
          description: 'dummy',
        ),
        config: const FundConfig(),
        rules: const FundRulesModel(monthlyFee: 0),
        financials: const FundFinancialsModel(),
      )),
    );
  });
  late CheckLoanEligibilityUseCase useCase;
  late MockTransactionRepository mockTransactionRepository;
  late MockFundRepository mockFundRepository;

  setUp(() {
    mockTransactionRepository = MockTransactionRepository();
    mockFundRepository = MockFundRepository();
    useCase = CheckLoanEligibilityUseCase(
      mockTransactionRepository,
      mockFundRepository,
    );
  });

  group('CheckLoanEligibilityUseCase', () {
    const tUserId = 'user123';
    const tFundId = 'fund456';

    // Helper function to create a test fund
    FundModel createTestFund({int loanEligibilityMonths = 3}) {
      return FundModel(
        fundId: tFundId,
        details: FundDetailsModel(
          name: MultilingualNameModel(
            ar: 'صندوق الاختبار',
            en: 'Test Fund',
          ),
          description: 'Test fund description',
        ),
        config: FundConfig(
          canLend: true,
          hasMandatoryFee: true,
          allowDonations: true,
          requiresGuarantor: false,
          distributesProfits: false,
          loanEligibilityMonths: loanEligibilityMonths,
        ),
        rules: FundRulesModel(
          monthlyFee: 100.0,
          penaltyMonthsLimit: 3,
        ),
        financials: const FundFinancialsModel(
          totalBalance: 10000.0,
          totalDebt: 0.0,
        ),
      );
    }

    // Helper function to create monthly fee transactions
    List<TransactionModel> createMonthlyFeeTransactions({
      required int count,
      DateTime? startDate,
    }) {
      final transactions = <TransactionModel>[];
      final now = startDate ?? DateTime.now();
      
      for (int i = 0; i < count; i++) {
        final date = DateTime(now.year, now.month - i, 15);
        transactions.add(TransactionModel(
          transactionId: 'tx_${i}',
          type: TransactionType.monthlyFeeDeduction,
          amount: 100.0,
          status: TransactionStatus.approved,
          relatedUsers: [tUserId],
          fundId: tFundId,
          performedBy: 'admin',
          createdAt: date,
          updatedAt: date,
        ));
      }
      
      return transactions;
    }

    group('with default rule (3 months)', () {
      test('should return eligible when user has 3 consecutive monthly payments', () async {
        // arrange
        final testFund = createTestFund(loanEligibilityMonths: 3);
        final transactions = createMonthlyFeeTransactions(count: 3);

        when(mockFundRepository.getFundById(tFundId))
            .thenAnswer((_) async => Right(testFund));
        when(mockTransactionRepository.getLastPayments(
          uid: tUserId,
          limit: 6,
          fundId: tFundId,
          transactionType: TransactionType.monthlyFeeDeduction,
        )).thenAnswer((_) async => Right(transactions));

        // act
        final result = await useCase(uid: tUserId, fundId: tFundId);

        // assert
        result.fold(
          (failure) => fail('Should return Right'),
          (eligibilityResult) {
            expect(eligibilityResult.isEligible, true);
            expect(eligibilityResult.consecutiveMonthsContributed, 3);
            expect(eligibilityResult.requiredMonths, 3);
            expect(eligibilityResult.reason, null);
          },
        );
      });

      test('should return eligible when user has more than 3 consecutive monthly payments', () async {
        // arrange
        final testFund = createTestFund(loanEligibilityMonths: 3);
        final transactions = createMonthlyFeeTransactions(count: 6);

        when(mockFundRepository.getFundById(tFundId))
            .thenAnswer((_) async => Right(testFund));
        when(mockTransactionRepository.getLastPayments(
          uid: tUserId,
          limit: 6,
          fundId: tFundId,
          transactionType: TransactionType.monthlyFeeDeduction,
        )).thenAnswer((_) async => Right(transactions));

        // act
        final result = await useCase(uid: tUserId, fundId: tFundId);

        // assert
        result.fold(
          (failure) => fail('Should return Right'),
          (eligibilityResult) {
            expect(eligibilityResult.isEligible, true);
            // The use case only counts up to the required months (3)
            expect(eligibilityResult.consecutiveMonthsContributed, 3);
            expect(eligibilityResult.requiredMonths, 3);
          },
        );
      });

      test('should return not eligible when user has only 2 consecutive monthly payments', () async {
        // arrange
        final testFund = createTestFund(loanEligibilityMonths: 3);
        final transactions = createMonthlyFeeTransactions(count: 2);

        when(mockFundRepository.getFundById(tFundId))
            .thenAnswer((_) async => Right(testFund));
        when(mockTransactionRepository.getLastPayments(
          uid: tUserId,
          limit: 6,
          fundId: tFundId,
          transactionType: TransactionType.monthlyFeeDeduction,
        )).thenAnswer((_) async => Right(transactions));

        // act
        final result = await useCase(uid: tUserId, fundId: tFundId);

        // assert
        result.fold(
          (failure) => fail('Should return Right'),
          (eligibilityResult) {
            expect(eligibilityResult.isEligible, false);
            expect(eligibilityResult.consecutiveMonthsContributed, 2);
            expect(eligibilityResult.requiredMonths, 3);
            expect(eligibilityResult.reason, contains('يجب على العضو المساهمة لمدة 3 أشهر متتالية على الأقل'));
          },
        );
      });

      test('should return not eligible when user has no monthly payments', () async {
        // arrange
        final testFund = createTestFund(loanEligibilityMonths: 3);
        final transactions = <TransactionModel>[];

        when(mockFundRepository.getFundById(tFundId))
            .thenAnswer((_) async => Right(testFund));
        when(mockTransactionRepository.getLastPayments(
          uid: tUserId,
          limit: 6,
          fundId: tFundId,
          transactionType: TransactionType.monthlyFeeDeduction,
        )).thenAnswer((_) async => Right(transactions));

        // act
        final result = await useCase(uid: tUserId, fundId: tFundId);

        // assert
        result.fold(
          (failure) => fail('Should return Right'),
          (eligibilityResult) {
            expect(eligibilityResult.isEligible, false);
            expect(eligibilityResult.consecutiveMonthsContributed, 0);
            expect(eligibilityResult.requiredMonths, 3);
            expect(eligibilityResult.reason, contains('يجب على العضو المساهمة لمدة 3 أشهر متتالية على الأقل'));
          },
        );
      });

      test('should return not eligible when payments are not consecutive', () async {
        // arrange
        final testFund = createTestFund(loanEligibilityMonths: 3);
        final now = DateTime.now();
        
        // Create payments with a gap (skip one month)
        final transactions = [
          TransactionModel(
            transactionId: 'tx_0',
            type: TransactionType.monthlyFeeDeduction,
            amount: 100.0,
            status: TransactionStatus.approved,
            relatedUsers: [tUserId],
            fundId: tFundId,
            performedBy: 'admin',
            createdAt: DateTime(now.year, now.month, 15),
            updatedAt: DateTime(now.year, now.month, 15),
          ),
          TransactionModel(
            transactionId: 'tx_1',
            type: TransactionType.monthlyFeeDeduction,
            amount: 100.0,
            status: TransactionStatus.approved,
            relatedUsers: [tUserId],
            fundId: tFundId,
            performedBy: 'admin',
            createdAt: DateTime(now.year, now.month - 2, 15), // Skip month -1
            updatedAt: DateTime(now.year, now.month - 2, 15),
          ),
          TransactionModel(
            transactionId: 'tx_2',
            type: TransactionType.monthlyFeeDeduction,
            amount: 100.0,
            status: TransactionStatus.approved,
            relatedUsers: [tUserId],
            fundId: tFundId,
            performedBy: 'admin',
            createdAt: DateTime(now.year, now.month - 3, 15),
            updatedAt: DateTime(now.year, now.month - 3, 15),
          ),
        ];

        when(mockFundRepository.getFundById(tFundId))
            .thenAnswer((_) async => Right(testFund));
        when(mockTransactionRepository.getLastPayments(
          uid: tUserId,
          limit: 6,
          fundId: tFundId,
          transactionType: TransactionType.monthlyFeeDeduction,
        )).thenAnswer((_) async => Right(transactions));

        // act
        final result = await useCase(uid: tUserId, fundId: tFundId);

        // assert
        result.fold(
          (failure) => fail('Should return Right'),
          (eligibilityResult) {
            expect(eligibilityResult.isEligible, false);
            expect(eligibilityResult.consecutiveMonthsContributed, 1);
            expect(eligibilityResult.requiredMonths, 3);
          },
        );
      });
    });

    group('with custom rule (6 months)', () {
      test('should return eligible when user has 6 consecutive monthly payments', () async {
        // arrange
        final testFund = createTestFund(loanEligibilityMonths: 6);
        final transactions = createMonthlyFeeTransactions(count: 6);

        when(mockFundRepository.getFundById(tFundId))
            .thenAnswer((_) async => Right(testFund));
        when(mockTransactionRepository.getLastPayments(
          uid: tUserId,
          limit: 12,
          fundId: tFundId,
          transactionType: TransactionType.monthlyFeeDeduction,
        )).thenAnswer((_) async => Right(transactions));

        // act
        final result = await useCase(uid: tUserId, fundId: tFundId);

        // assert
        result.fold(
          (failure) => fail('Should return Right'),
          (eligibilityResult) {
            expect(eligibilityResult.isEligible, true);
            expect(eligibilityResult.consecutiveMonthsContributed, 6);
            expect(eligibilityResult.requiredMonths, 6);
          },
        );
      });

      test('should return not eligible when user has only 5 consecutive monthly payments', () async {
        // arrange
        final testFund = createTestFund(loanEligibilityMonths: 6);
        final transactions = createMonthlyFeeTransactions(count: 5);

        when(mockFundRepository.getFundById(tFundId))
            .thenAnswer((_) async => Right(testFund));
        when(mockTransactionRepository.getLastPayments(
          uid: tUserId,
          limit: 12,
          fundId: tFundId,
          transactionType: TransactionType.monthlyFeeDeduction,
        )).thenAnswer((_) async => Right(transactions));

        // act
        final result = await useCase(uid: tUserId, fundId: tFundId);

        // assert
        result.fold(
          (failure) => fail('Should return Right'),
          (eligibilityResult) {
            expect(eligibilityResult.isEligible, false);
            expect(eligibilityResult.consecutiveMonthsContributed, 5);
            expect(eligibilityResult.requiredMonths, 6);
            expect(eligibilityResult.reason, contains('يجب على العضو المساهمة لمدة 6 أشهر متتالية على الأقل'));
          },
        );
      });

      test('should return not eligible when user has 3 consecutive monthly payments (less than required 6)', () async {
        // arrange
        final testFund = createTestFund(loanEligibilityMonths: 6);
        final transactions = createMonthlyFeeTransactions(count: 3);

        when(mockFundRepository.getFundById(tFundId))
            .thenAnswer((_) async => Right(testFund));
        when(mockTransactionRepository.getLastPayments(
          uid: tUserId,
          limit: 12,
          fundId: tFundId,
          transactionType: TransactionType.monthlyFeeDeduction,
        )).thenAnswer((_) async => Right(transactions));

        // act
        final result = await useCase(uid: tUserId, fundId: tFundId);

        // assert
        result.fold(
          (failure) => fail('Should return Right'),
          (eligibilityResult) {
            expect(eligibilityResult.isEligible, false);
            expect(eligibilityResult.consecutiveMonthsContributed, 3);
            expect(eligibilityResult.requiredMonths, 6);
            expect(eligibilityResult.reason, contains('يجب على العضو المساهمة لمدة 6 أشهر متتالية على الأقل'));
          },
        );
      });
    });

    group('error handling', () {
      test('should return failure when fund repository fails', () async {
        // arrange
        const tFailure = ServerFailure('Fund not found');
        when(mockFundRepository.getFundById(tFundId))
            .thenAnswer((_) async => const Left(tFailure));

        // act
        final result = await useCase(uid: tUserId, fundId: tFundId);

        // assert
        expect(result, const Left(tFailure));
        verify(mockFundRepository.getFundById(tFundId));
        verifyNoMoreInteractions(mockFundRepository);
        verifyZeroInteractions(mockTransactionRepository);
      });

      test('should return failure when transaction repository fails', () async {
        // arrange
        final testFund = createTestFund(loanEligibilityMonths: 3);
        const tFailure = ServerFailure('Database error');

        when(mockFundRepository.getFundById(tFundId))
            .thenAnswer((_) async => Right(testFund));
        when(mockTransactionRepository.getLastPayments(
          uid: anyNamed('uid'),
          limit: anyNamed('limit'),
          fundId: anyNamed('fundId'),
          transactionType: anyNamed('transactionType'),
        )).thenAnswer((_) async => const Left(tFailure));

        // act
        final result = await useCase(uid: tUserId, fundId: tFundId);

        // assert
        expect(result, const Left(tFailure));
        verify(mockFundRepository.getFundById(tFundId));
        verify(mockTransactionRepository.getLastPayments(
          uid: tUserId,
          limit: 6,
          fundId: tFundId,
          transactionType: TransactionType.monthlyFeeDeduction,
        ));
        verifyNoMoreInteractions(mockFundRepository);
        verifyNoMoreInteractions(mockTransactionRepository);
      });

      test('should return GeneralFailure when an unexpected error occurs', () async {
        // arrange
        when(mockFundRepository.getFundById(tFundId))
            .thenThrow(Exception('Unexpected error'));

        // act
        final result = await useCase(uid: tUserId, fundId: tFundId);

        // assert
        expect(result, isA<Left<Failure, LoanEligibilityResult>>());
        verify(mockFundRepository.getFundById(tFundId));
        verifyNoMoreInteractions(mockFundRepository);
        verifyZeroInteractions(mockTransactionRepository);
      });
    });

    group('edge cases', () {
      test('should handle fund with loanEligibilityMonths set to 1', () async {
        // arrange
        final testFund = createTestFund(loanEligibilityMonths: 1);
        final transactions = createMonthlyFeeTransactions(count: 1);

        when(mockFundRepository.getFundById(tFundId))
            .thenAnswer((_) async => Right(testFund));
        when(mockTransactionRepository.getLastPayments(
          uid: tUserId,
          limit: 2,
          fundId: tFundId,
          transactionType: TransactionType.monthlyFeeDeduction,
        )).thenAnswer((_) async => Right(transactions));

        // act
        final result = await useCase(uid: tUserId, fundId: tFundId);

        // assert
        result.fold(
          (failure) => fail('Should return Right'),
          (eligibilityResult) {
            expect(eligibilityResult.isEligible, true);
            expect(eligibilityResult.consecutiveMonthsContributed, 1);
            expect(eligibilityResult.requiredMonths, 1);
          },
        );
      });

      test('should handle fund with loanEligibilityMonths set to 12', () async {
        // arrange
        final testFund = createTestFund(loanEligibilityMonths: 12);
        final transactions = createMonthlyFeeTransactions(count: 12);

        when(mockFundRepository.getFundById(tFundId))
            .thenAnswer((_) async => Right(testFund));
        when(mockTransactionRepository.getLastPayments(
          uid: tUserId,
          limit: 24,
          fundId: tFundId,
          transactionType: TransactionType.monthlyFeeDeduction,
        )).thenAnswer((_) async => Right(transactions));

        // act
        final result = await useCase(uid: tUserId, fundId: tFundId);

        // assert
        result.fold(
          (failure) => fail('Should return Right'),
          (eligibilityResult) {
            expect(eligibilityResult.isEligible, true);
            expect(eligibilityResult.consecutiveMonthsContributed, 12);
            expect(eligibilityResult.requiredMonths, 12);
          },
        );
      });

      test('should return not eligible when fund does not support loans (canLend: false)', () async {
        // arrange
        final testFund = createTestFund(loanEligibilityMonths: 3).copyWith(
          config: const FundConfig(
            canLend: false,
            hasMandatoryFee: true,
            allowDonations: true,
            requiresGuarantor: false,
            distributesProfits: false,
            loanEligibilityMonths: null,
          ),
        );
        final transactions = createMonthlyFeeTransactions(count: 6);

        when(mockFundRepository.getFundById(tFundId))
            .thenAnswer((_) async => Right(testFund));
        when(mockTransactionRepository.getLastPayments(
          uid: tUserId,
          limit: 6,
          fundId: tFundId,
          transactionType: TransactionType.monthlyFeeDeduction,
        )).thenAnswer((_) async => Right(transactions));

        // act
        final result = await useCase(uid: tUserId, fundId: tFundId);

        // assert
        result.fold(
          (failure) => fail('Should return Right'),
          (eligibilityResult) {
            expect(eligibilityResult.isEligible, false);
            expect(eligibilityResult.reason, contains('does not support loans'));
            expect(eligibilityResult.consecutiveMonthsContributed, 0);
            expect(eligibilityResult.requiredMonths, 0);
          },
        );
      });

      test('should return not eligible when fund has loanEligibilityMonths set to null', () async {
        // arrange
        final testFund = createTestFund(loanEligibilityMonths: 3).copyWith(
          config: const FundConfig(
            canLend: true,
            hasMandatoryFee: true,
            allowDonations: true,
            requiresGuarantor: false,
            distributesProfits: false,
            loanEligibilityMonths: null,
          ),
        );
        final transactions = createMonthlyFeeTransactions(count: 6);

        when(mockFundRepository.getFundById(tFundId))
            .thenAnswer((_) async => Right(testFund));
        when(mockTransactionRepository.getLastPayments(
          uid: tUserId,
          limit: 6,
          fundId: tFundId,
          transactionType: TransactionType.monthlyFeeDeduction,
        )).thenAnswer((_) async => Right(transactions));

        // act
        final result = await useCase(uid: tUserId, fundId: tFundId);

        // assert
        result.fold(
          (failure) => fail('Should return Right'),
          (eligibilityResult) {
            expect(eligibilityResult.isEligible, false);
            expect(eligibilityResult.reason, contains('does not support loans'));
            expect(eligibilityResult.consecutiveMonthsContributed, 0);
            expect(eligibilityResult.requiredMonths, 0);
          },
        );
      });
    });
  });
}
