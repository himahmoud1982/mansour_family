import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:mansour_family/core/error/failures.dart';
import 'package:mansour_family/features/funds/data/models/fund_model.dart';
import 'package:mansour_family/features/user/data/models/multilingual_name_model.dart';
import 'package:mansour_family/features/funds/domain/repositories/fund_repository.dart';
import 'package:mansour_family/features/funds/presentation/providers/fund_provider.dart';
import 'package:riverpod/riverpod.dart';

@GenerateMocks([
  FundRepository,
])
import 'fund_notifier_test.mocks.dart';

void main() {
  // Provide dummy values for Mockito
  setUpAll(() {
    // Provide dummy for Either<Failure, void>
    provideDummy<Either<Failure, void>>(
      const Right(null),
    );
    
    // Provide dummy for Either<Failure, List<FundModel>>
    provideDummy<Either<Failure, List<FundModel>>>(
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

  late MockFundRepository mockFundRepository;
  late ProviderContainer container;

  setUp(() {
    mockFundRepository = MockFundRepository();

    container = ProviderContainer(
      overrides: [
        fundRepositoryProvider.overrideWithValue(mockFundRepository),
      ],
    );
  });

  tearDown(() {
    container.dispose();
  });

  group('FundNotifier', () {
    late FundNotifier notifier;

    setUp(() {
      notifier = container.read(fundNotifierProvider.notifier);
    });

    final tFund = FundModel(
      fundId: 'fund123',
      details: const FundDetailsModel(
        name: MultilingualNameModel(
          ar: 'صندوق الأسرة',
          en: 'Family Fund',
        ),
        description: 'Test fund',
      ),
      config: const FundConfig(
        canLend: true,
        hasMandatoryFee: true,
        allowDonations: true,
        requiresGuarantor: false,
        distributesProfits: false,
        loanEligibilityMonths: 3,
      ),
      rules: const FundRulesModel(
        monthlyFee: 50.0,
        penaltyMonthsLimit: 3,
      ),
      financials: const FundFinancialsModel(
        totalBalance: 1000.0,
        totalDebt: 200.0,
      ),
    );

    group('createFund', () {
      test('should call createFund and return true on success', () async {
        // arrange
        when(mockFundRepository.createFund(any))
            .thenAnswer((_) async => const Right(null));
        when(mockFundRepository.getAllFunds())
            .thenAnswer((_) async => const Right([]));

        // act
        final result = await notifier.createFund(tFund);

        // assert
        expect(result, true);
        verify(mockFundRepository.createFund(tFund));
        verify(mockFundRepository.getAllFunds());
        verifyNoMoreInteractions(mockFundRepository);
      });

      test('should return false and set error state on failure', () async {
        // arrange
        when(mockFundRepository.createFund(any))
            .thenAnswer((_) async => const Left(ValidationFailure('Invalid fund data')));

        // act
        final result = await notifier.createFund(tFund);

        // assert
        expect(result, false);
        verify(mockFundRepository.createFund(tFund));
        verifyNoMoreInteractions(mockFundRepository);
      });
    });

    group('updateFund', () {
      test('should call updateFund and return true on success', () async {
        // arrange
        when(mockFundRepository.updateFund(any))
            .thenAnswer((_) async => const Right(null));
        when(mockFundRepository.getAllFunds())
            .thenAnswer((_) async => const Right([]));
        when(mockFundRepository.getFundById(any))
            .thenAnswer((_) async => Right(tFund));

        // act
        final result = await notifier.updateFund(tFund);

        // assert
        expect(result, true);
        verify(mockFundRepository.updateFund(tFund));
        verify(mockFundRepository.getAllFunds());
        verify(mockFundRepository.getFundById(tFund.fundId));
        verifyNoMoreInteractions(mockFundRepository);
      });

      test('should return false and set error state on failure', () async {
        // arrange
        when(mockFundRepository.updateFund(any))
            .thenAnswer((_) async => const Left(ValidationFailure('Fund not found')));

        // act
        final result = await notifier.updateFund(tFund);

        // assert
        expect(result, false);
        verify(mockFundRepository.updateFund(tFund));
        verifyNoMoreInteractions(mockFundRepository);
      });
    });

    group('deleteFund', () {
      const tFundId = 'fund123';

      test('should call deleteFund and return true on success', () async {
        // arrange
        when(mockFundRepository.deleteFund(any))
            .thenAnswer((_) async => const Right(null));
        when(mockFundRepository.getAllFunds())
            .thenAnswer((_) async => const Right([]));

        // act
        final result = await notifier.deleteFund(tFundId);

        // assert
        expect(result, true);
        verify(mockFundRepository.deleteFund(tFundId));
        verify(mockFundRepository.getAllFunds());
        verifyNoMoreInteractions(mockFundRepository);
      });

      test('should return false and set error state on failure', () async {
        // arrange
        when(mockFundRepository.deleteFund(any))
            .thenAnswer((_) async => const Left(ValidationFailure('Fund not found')));

        // act
        final result = await notifier.deleteFund(tFundId);

        // assert
        expect(result, false);
        verify(mockFundRepository.deleteFund(tFundId));
        verifyNoMoreInteractions(mockFundRepository);
      });
    });

    group('getLendingFunds', () {
      final tFunds = [
        FundModel(
          fundId: 'fund1',
          details: const FundDetailsModel(
            name: MultilingualNameModel(
              ar: 'صندوق 1',
              en: 'Fund 1',
            ),
            description: 'Lending fund',
          ),
          config: const FundConfig(
            canLend: true,
            hasMandatoryFee: true,
            allowDonations: true,
            requiresGuarantor: false,
            distributesProfits: false,
            loanEligibilityMonths: 3,
          ),
          rules: const FundRulesModel(
            monthlyFee: 50.0,
            penaltyMonthsLimit: 3,
          ),
          financials: const FundFinancialsModel(
            totalBalance: 1000.0,
            totalDebt: 200.0,
          ),
        ),
        FundModel(
          fundId: 'fund2',
          details: const FundDetailsModel(
            name: MultilingualNameModel(
              ar: 'صندوق 2',
              en: 'Fund 2',
            ),
            description: 'Charity fund',
          ),
          config: const FundConfig(
            canLend: false,
            hasMandatoryFee: false,
            allowDonations: true,
            requiresGuarantor: false,
            distributesProfits: false,
          ),
          rules: const FundRulesModel(
            monthlyFee: 0.0,
            penaltyMonthsLimit: 0,
          ),
          financials: const FundFinancialsModel(
            totalBalance: 500.0,
            totalDebt: 0.0,
          ),
        ),
      ];

      test('should return funds that allow lending on success', () async {
        // arrange
        when(mockFundRepository.getAllFunds())
            .thenAnswer((_) async => Right(tFunds));

        // act
        final result = await notifier.getLendingFunds();

        // assert
        expect(result.length, 1);
        expect(result[0].fundId, 'fund1');
        verify(mockFundRepository.getAllFunds());
        verifyNoMoreInteractions(mockFundRepository);
      });

      test('should return empty list on failure', () async {
        // arrange
        when(mockFundRepository.getAllFunds())
            .thenAnswer((_) async => const Left(ValidationFailure('Error fetching funds')));

        // act
        final result = await notifier.getLendingFunds();

        // assert
        expect(result, isEmpty);
        verify(mockFundRepository.getAllFunds());
        verifyNoMoreInteractions(mockFundRepository);
      });
    });

    group('getMandatoryFunds', () {
      final tFunds = [
        FundModel(
          fundId: 'fund1',
          details: const FundDetailsModel(
            name: MultilingualNameModel(
              ar: 'صندوق 1',
              en: 'Fund 1',
            ),
            description: 'Mandatory fund',
          ),
          config: const FundConfig(
            canLend: true,
            hasMandatoryFee: true,
            allowDonations: true,
            requiresGuarantor: false,
            distributesProfits: false,
            loanEligibilityMonths: 3,
          ),
          rules: const FundRulesModel(
            monthlyFee: 50.0,
            penaltyMonthsLimit: 3,
          ),
          financials: const FundFinancialsModel(
            totalBalance: 1000.0,
            totalDebt: 200.0,
          ),
        ),
        FundModel(
          fundId: 'fund2',
          details: const FundDetailsModel(
            name: MultilingualNameModel(
              ar: 'صندوق 2',
              en: 'Fund 2',
            ),
            description: 'Optional fund',
          ),
          config: const FundConfig(
            canLend: false,
            hasMandatoryFee: false,
            allowDonations: true,
            requiresGuarantor: false,
            distributesProfits: false,
          ),
          rules: const FundRulesModel(
            monthlyFee: 0.0,
            penaltyMonthsLimit: 0,
          ),
          financials: const FundFinancialsModel(
            totalBalance: 500.0,
            totalDebt: 0.0,
          ),
        ),
      ];

      test('should return only mandatory funds on success', () async {
        // arrange
        when(mockFundRepository.getAllFunds())
            .thenAnswer((_) async => Right(tFunds));

        // act
        final result = await notifier.getMandatoryFunds();

        // assert
        expect(result.length, 1);
        expect(result[0].fundId, 'fund1');
        verify(mockFundRepository.getAllFunds());
        verifyNoMoreInteractions(mockFundRepository);
      });

      test('should return empty list on failure', () async {
        // arrange
        when(mockFundRepository.getAllFunds())
            .thenAnswer((_) async => const Left(ValidationFailure('Error fetching funds')));

        // act
        final result = await notifier.getMandatoryFunds();

        // assert
        expect(result, isEmpty);
        verify(mockFundRepository.getAllFunds());
        verifyNoMoreInteractions(mockFundRepository);
      });
    });

    group('getDonationFunds', () {
      final tFunds = [
        FundModel(
          fundId: 'fund1',
          details: const FundDetailsModel(
            name: MultilingualNameModel(
              ar: 'صندوق 1',
              en: 'Fund 1',
            ),
            description: 'Donation fund',
          ),
          config: const FundConfig(
            canLend: false,
            hasMandatoryFee: false,
            allowDonations: true,
            requiresGuarantor: false,
            distributesProfits: false,
          ),
          rules: const FundRulesModel(
            monthlyFee: 0.0,
            penaltyMonthsLimit: 0,
          ),
          financials: const FundFinancialsModel(
            totalBalance: 1000.0,
            totalDebt: 0.0,
          ),
        ),
        FundModel(
          fundId: 'fund2',
          details: const FundDetailsModel(
            name: MultilingualNameModel(
              ar: 'صندوق 2',
              en: 'Fund 2',
            ),
            description: 'No donation fund',
          ),
          config: const FundConfig(
            canLend: false,
            hasMandatoryFee: false,
            allowDonations: false,
            requiresGuarantor: false,
            distributesProfits: false,
          ),
          rules: const FundRulesModel(
            monthlyFee: 0.0,
            penaltyMonthsLimit: 0,
          ),
          financials: const FundFinancialsModel(
            totalBalance: 500.0,
            totalDebt: 0.0,
          ),
        ),
      ];

      test('should return only funds that allow donations on success', () async {
        // arrange
        when(mockFundRepository.getAllFunds())
            .thenAnswer((_) async => Right(tFunds));

        // act
        final result = await notifier.getDonationFunds();

        // assert
        expect(result.length, 1);
        expect(result[0].fundId, 'fund1');
        verify(mockFundRepository.getAllFunds());
        verifyNoMoreInteractions(mockFundRepository);
      });

      test('should return empty list on failure', () async {
        // arrange
        when(mockFundRepository.getAllFunds())
            .thenAnswer((_) async => const Left(ValidationFailure('Error fetching funds')));

        // act
        final result = await notifier.getDonationFunds();

        // assert
        expect(result, isEmpty);
        verify(mockFundRepository.getAllFunds());
        verifyNoMoreInteractions(mockFundRepository);
      });
    });

    group('getProfitSharingFunds', () {
      final tFunds = [
        FundModel(
          fundId: 'fund1',
          details: const FundDetailsModel(
            name: MultilingualNameModel(
              ar: 'صندوق 1',
              en: 'Fund 1',
            ),
            description: 'Profit sharing fund',
          ),
          config: const FundConfig(
            canLend: true,
            hasMandatoryFee: true,
            allowDonations: true,
            requiresGuarantor: false,
            distributesProfits: true,
            loanEligibilityMonths: 3,
          ),
          rules: const FundRulesModel(
            monthlyFee: 50.0,
            penaltyMonthsLimit: 3,
          ),
          financials: const FundFinancialsModel(
            totalBalance: 1000.0,
            totalDebt: 200.0,
          ),
        ),
        FundModel(
          fundId: 'fund2',
          details: const FundDetailsModel(
            name: MultilingualNameModel(
              ar: 'صندوق 2',
              en: 'Fund 2',
            ),
            description: 'No profit sharing fund',
          ),
          config: const FundConfig(
            canLend: false,
            hasMandatoryFee: false,
            allowDonations: true,
            requiresGuarantor: false,
            distributesProfits: false,
          ),
          rules: const FundRulesModel(
            monthlyFee: 0.0,
            penaltyMonthsLimit: 0,
          ),
          financials: const FundFinancialsModel(
            totalBalance: 500.0,
            totalDebt: 0.0,
          ),
        ),
      ];

      test('should return only funds that distribute profits on success', () async {
        // arrange
        when(mockFundRepository.getAllFunds())
            .thenAnswer((_) async => Right(tFunds));

        // act
        final result = await notifier.getProfitSharingFunds();

        // assert
        expect(result.length, 1);
        expect(result[0].fundId, 'fund1');
        verify(mockFundRepository.getAllFunds());
        verifyNoMoreInteractions(mockFundRepository);
      });

      test('should return empty list on failure', () async {
        // arrange
        when(mockFundRepository.getAllFunds())
            .thenAnswer((_) async => const Left(ValidationFailure('Error fetching funds')));

        // act
        final result = await notifier.getProfitSharingFunds();

        // assert
        expect(result, isEmpty);
        verify(mockFundRepository.getAllFunds());
        verifyNoMoreInteractions(mockFundRepository);
      });
    });

    group('getGuarantorRequiredFunds', () {
      final tFunds = [
        FundModel(
          fundId: 'fund1',
          details: const FundDetailsModel(
            name: MultilingualNameModel(
              ar: 'صندوق 1',
              en: 'Fund 1',
            ),
            description: 'Guarantor required fund',
          ),
          config: const FundConfig(
            canLend: true,
            hasMandatoryFee: true,
            allowDonations: true,
            requiresGuarantor: true,
            distributesProfits: false,
            loanEligibilityMonths: 3,
          ),
          rules: const FundRulesModel(
            monthlyFee: 50.0,
            penaltyMonthsLimit: 3,
          ),
          financials: const FundFinancialsModel(
            totalBalance: 1000.0,
            totalDebt: 200.0,
          ),
        ),
        FundModel(
          fundId: 'fund2',
          details: const FundDetailsModel(
            name: MultilingualNameModel(
              ar: 'صندوق 2',
              en: 'Fund 2',
            ),
            description: 'No guarantor required fund',
          ),
          config: const FundConfig(
            canLend: true,
            hasMandatoryFee: true,
            allowDonations: true,
            requiresGuarantor: false,
            distributesProfits: false,
            loanEligibilityMonths: 3,
          ),
          rules: const FundRulesModel(
            monthlyFee: 50.0,
            penaltyMonthsLimit: 3,
          ),
          financials: const FundFinancialsModel(
            totalBalance: 500.0,
            totalDebt: 0.0,
          ),
        ),
      ];

      test('should return only funds that require guarantors on success', () async {
        // arrange
        when(mockFundRepository.getAllFunds())
            .thenAnswer((_) async => Right(tFunds));

        // act
        final result = await notifier.getGuarantorRequiredFunds();

        // assert
        expect(result.length, 1);
        expect(result[0].fundId, 'fund1');
        verify(mockFundRepository.getAllFunds());
        verifyNoMoreInteractions(mockFundRepository);
      });

      test('should return empty list on failure', () async {
        // arrange
        when(mockFundRepository.getAllFunds())
            .thenAnswer((_) async => const Left(ValidationFailure('Error fetching funds')));

        // act
        final result = await notifier.getGuarantorRequiredFunds();

        // assert
        expect(result, isEmpty);
        verify(mockFundRepository.getAllFunds());
        verifyNoMoreInteractions(mockFundRepository);
      });
    });

    group('getTotalFundBalance', () {
      final tFunds = [
        FundModel(
          fundId: 'fund1',
          details: const FundDetailsModel(
            name: MultilingualNameModel(
              ar: 'صندوق 1',
              en: 'Fund 1',
            ),
            description: 'Fund 1',
          ),
          config: const FundConfig(
            canLend: true,
            hasMandatoryFee: true,
            allowDonations: true,
            requiresGuarantor: false,
            distributesProfits: false,
            loanEligibilityMonths: 3,
          ),
          rules: const FundRulesModel(
            monthlyFee: 50.0,
            penaltyMonthsLimit: 3,
          ),
          financials: const FundFinancialsModel(
            totalBalance: 1000.0,
            totalDebt: 200.0,
          ),
        ),
        FundModel(
          fundId: 'fund2',
          details: const FundDetailsModel(
            name: MultilingualNameModel(
              ar: 'صندوق 2',
              en: 'Fund 2',
            ),
            description: 'Fund 2',
          ),
          config: const FundConfig(
            canLend: false,
            hasMandatoryFee: false,
            allowDonations: true,
            requiresGuarantor: false,
            distributesProfits: false,
          ),
          rules: const FundRulesModel(
            monthlyFee: 0.0,
            penaltyMonthsLimit: 0,
          ),
          financials: const FundFinancialsModel(
            totalBalance: 500.0,
            totalDebt: 0.0,
          ),
        ),
      ];

      test('should return total balance across all funds on success', () async {
        // arrange
        when(mockFundRepository.getAllFunds())
            .thenAnswer((_) async => Right(tFunds));

        // act
        final result = await notifier.getTotalFundBalance();

        // assert
        expect(result, 1500.0);
        verify(mockFundRepository.getAllFunds());
        verifyNoMoreInteractions(mockFundRepository);
      });

      test('should return 0.0 on failure', () async {
        // arrange
        when(mockFundRepository.getAllFunds())
            .thenAnswer((_) async => const Left(ValidationFailure('Error fetching funds')));

        // act
        final result = await notifier.getTotalFundBalance();

        // assert
        expect(result, 0.0);
        verify(mockFundRepository.getAllFunds());
        verifyNoMoreInteractions(mockFundRepository);
      });
    });

    group('getTotalFundDebt', () {
      final tFunds = [
        FundModel(
          fundId: 'fund1',
          details: const FundDetailsModel(
            name: MultilingualNameModel(
              ar: 'صندوق 1',
              en: 'Fund 1',
            ),
            description: 'Fund 1',
          ),
          config: const FundConfig(
            canLend: true,
            hasMandatoryFee: true,
            allowDonations: true,
            requiresGuarantor: false,
            distributesProfits: false,
            loanEligibilityMonths: 3,
          ),
          rules: const FundRulesModel(
            monthlyFee: 50.0,
            penaltyMonthsLimit: 3,
          ),
          financials: const FundFinancialsModel(
            totalBalance: 1000.0,
            totalDebt: 200.0,
          ),
        ),
        FundModel(
          fundId: 'fund2',
          details: const FundDetailsModel(
            name: MultilingualNameModel(
              ar: 'صندوق 2',
              en: 'Fund 2',
            ),
            description: 'Fund 2',
          ),
          config: const FundConfig(
            canLend: false,
            hasMandatoryFee: false,
            allowDonations: true,
            requiresGuarantor: false,
            distributesProfits: false,
          ),
          rules: const FundRulesModel(
            monthlyFee: 0.0,
            penaltyMonthsLimit: 0,
          ),
          financials: const FundFinancialsModel(
            totalBalance: 500.0,
            totalDebt: 100.0,
          ),
        ),
      ];

      test('should return total debt across all funds on success', () async {
        // arrange
        when(mockFundRepository.getAllFunds())
            .thenAnswer((_) async => Right(tFunds));

        // act
        final result = await notifier.getTotalFundDebt();

        // assert
        expect(result, 300.0);
        verify(mockFundRepository.getAllFunds());
        verifyNoMoreInteractions(mockFundRepository);
      });

      test('should return 0.0 on failure', () async {
        // arrange
        when(mockFundRepository.getAllFunds())
            .thenAnswer((_) async => const Left(ValidationFailure('Error fetching funds')));

        // act
        final result = await notifier.getTotalFundDebt();

        // assert
        expect(result, 0.0);
        verify(mockFundRepository.getAllFunds());
        verifyNoMoreInteractions(mockFundRepository);
      });
    });
  });
}
