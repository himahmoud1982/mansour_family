import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:mansour_family/core/error/failures.dart';
import 'package:mansour_family/features/funds/data/models/wallet_model.dart';
import 'package:mansour_family/features/funds/domain/repositories/fund_repository.dart';
import 'package:mansour_family/features/funds/presentation/providers/wallet_provider.dart';
import 'package:riverpod/riverpod.dart';

@GenerateMocks([
  FundRepository,
])
import 'wallet_notifier_test.mocks.dart';

void main() {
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

  group('WalletNotifier', () {
    late WalletNotifier notifier;

    setUp(() {
      notifier = container.read(walletNotifierProvider.notifier);
    });

    group('updateWalletBalance', () {
      const tUid = 'user123';
      const tFundId = 'fund123';
      const tAmount = 100.0;

      test('should call updateWalletBalance and return true on success', () async {
        // arrange
        when(mockFundRepository.updateWalletBalance(
          uid: anyNamed('uid'),
          fundId: anyNamed('fundId'),
          amount: anyNamed('amount'),
        )).thenAnswer((_) async => const Right(null));

        // act
        final result = await notifier.updateWalletBalance(
          uid: tUid,
          fundId: tFundId,
          amount: tAmount,
        );

        // assert
        expect(result, true);
        verify(mockFundRepository.updateWalletBalance(
          uid: tUid,
          fundId: tFundId,
          amount: tAmount,
        ));
        verifyNoMoreInteractions(mockFundRepository);
      });

      test('should return false and set error state on failure', () async {
        // arrange
        when(mockFundRepository.updateWalletBalance(
          uid: anyNamed('uid'),
          fundId: anyNamed('fundId'),
          amount: anyNamed('amount'),
        )).thenAnswer((_) async => const Left(ValidationFailure('Invalid amount')));

        // act
        final result = await notifier.updateWalletBalance(
          uid: tUid,
          fundId: tFundId,
          amount: tAmount,
        );

        // assert
        expect(result, false);
        verify(mockFundRepository.updateWalletBalance(
          uid: tUid,
          fundId: tFundId,
          amount: tAmount,
        ));
        verifyNoMoreInteractions(mockFundRepository);
      });
    });

    group('suspendWallet', () {
      const tUid = 'user123';
      const tFundId = 'fund123';

      test('should call suspendWallet and return true on success', () async {
        // arrange
        when(mockFundRepository.suspendWallet(
          uid: anyNamed('uid'),
          fundId: anyNamed('fundId'),
        )).thenAnswer((_) async => const Right(null));

        // act
        final result = await notifier.suspendWallet(
          uid: tUid,
          fundId: tFundId,
        );

        // assert
        expect(result, true);
        verify(mockFundRepository.suspendWallet(
          uid: tUid,
          fundId: tFundId,
        ));
        verifyNoMoreInteractions(mockFundRepository);
      });

      test('should return false and set error state on failure', () async {
        // arrange
        when(mockFundRepository.suspendWallet(
          uid: anyNamed('uid'),
          fundId: anyNamed('fundId'),
        )).thenAnswer((_) async => const Left(ValidationFailure('Wallet not found')));

        // act
        final result = await notifier.suspendWallet(
          uid: tUid,
          fundId: tFundId,
        );

        // assert
        expect(result, false);
        verify(mockFundRepository.suspendWallet(
          uid: tUid,
          fundId: tFundId,
        ));
        verifyNoMoreInteractions(mockFundRepository);
      });
    });

    group('getTotalBalance', () {
      const tUid = 'user123';
      final tWallets = [
        WalletModel(
          uid: tUid,
          fundId: 'fund1',
          walletBalance: 100.0,
          loanDebt: 0.0,
          isActive: true,
          lastContributionDate: DateTime.now(),
          createdAt: DateTime.now(),
        ),
        WalletModel(
          uid: tUid,
          fundId: 'fund2',
          walletBalance: 200.0,
          loanDebt: 0.0,
          isActive: true,
          lastContributionDate: DateTime.now(),
          createdAt: DateTime.now(),
        ),
      ];

      test('should return total balance across all funds on success', () async {
        // arrange
        when(mockFundRepository.getUserWallets(any))
            .thenAnswer((_) async => Right(tWallets));

        // act
        final result = await notifier.getTotalBalance(tUid);

        // assert
        expect(result, 300.0);
        verify(mockFundRepository.getUserWallets(tUid));
        verifyNoMoreInteractions(mockFundRepository);
      });

      test('should return 0.0 on failure', () async {
        // arrange
        when(mockFundRepository.getUserWallets(any))
            .thenAnswer((_) async => const Left(ValidationFailure('User not found')));

        // act
        final result = await notifier.getTotalBalance(tUid);

        // assert
        expect(result, 0.0);
        verify(mockFundRepository.getUserWallets(tUid));
        verifyNoMoreInteractions(mockFundRepository);
      });
    });

    group('getTotalLoanDebt', () {
      const tUid = 'user123';
      final tWallets = [
        WalletModel(
          uid: tUid,
          fundId: 'fund1',
          walletBalance: 0.0,
          loanDebt: 150.0,
          isActive: true,
          lastContributionDate: DateTime.now(),
          createdAt: DateTime.now(),
        ),
        WalletModel(
          uid: tUid,
          fundId: 'fund2',
          walletBalance: 0.0,
          loanDebt: 250.0,
          isActive: true,
          lastContributionDate: DateTime.now(),
          createdAt: DateTime.now(),
        ),
      ];

      test('should return total loan debt across all funds on success', () async {
        // arrange
        when(mockFundRepository.getUserWallets(any))
            .thenAnswer((_) async => Right(tWallets));

        // act
        final result = await notifier.getTotalLoanDebt(tUid);

        // assert
        expect(result, 400.0);
        verify(mockFundRepository.getUserWallets(tUid));
        verifyNoMoreInteractions(mockFundRepository);
      });

      test('should return 0.0 on failure', () async {
        // arrange
        when(mockFundRepository.getUserWallets(any))
            .thenAnswer((_) async => const Left(ValidationFailure('User not found')));

        // act
        final result = await notifier.getTotalLoanDebt(tUid);

        // assert
        expect(result, 0.0);
        verify(mockFundRepository.getUserWallets(tUid));
        verifyNoMoreInteractions(mockFundRepository);
      });
    });
  });
}
