import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mansour_family/core/constants/firebase_constants.dart';
import 'package:mansour_family/core/error/failures.dart';
import 'package:mansour_family/features/funds/data/models/fund_model.dart';
import 'package:mansour_family/features/funds/data/models/wallet_model.dart';
import 'package:mansour_family/features/funds/domain/repositories/fund_repository.dart';

/// Implementation of FundRepository using Firestore
class FundRepositoryImpl implements FundRepository {
  final FirebaseFirestore _firestore;

  FundRepositoryImpl({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  @override
  Future<Either<Failure, List<FundModel>>> getAllFunds() async {
    try {
      final snapshot = await _firestore
          .collection(FirebaseConstants.fundsCollection)
          .get();

      final funds = snapshot.docs
          .map((doc) => FundModel.fromJson(doc.data()))
          .toList();

      return Right(funds);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to get funds'));
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, FundModel>> getFundById(String fundId) async {
    try {
      final doc = await _firestore
          .collection(FirebaseConstants.fundsCollection)
          .doc(fundId)
          .get();

      if (!doc.exists) {
        return Left(const NotFoundFailure('Fund not found'));
      }

      final fund = FundModel.fromJson(doc.data()!);
      return Right(fund);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to get fund'));
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> createFund(FundModel fund) async {
    try {
      await _firestore
          .collection(FirebaseConstants.fundsCollection)
          .doc(fund.fundId)
          .set(fund.toJson());

      return const Right(null);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to create fund'));
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> updateFund(FundModel fund) async {
    try {
      await _firestore
          .collection(FirebaseConstants.fundsCollection)
          .doc(fund.fundId)
          .update(fund.toJson());

      return const Right(null);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to update fund'));
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteFund(String fundId) async {
    try {
      await _firestore
          .collection(FirebaseConstants.fundsCollection)
          .doc(fundId)
          .delete();

      return const Right(null);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to delete fund'));
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, WalletModel>> getUserWallet({
    required String uid,
    required String fundId,
  }) async {
    try {
      final doc = await _firestore
          .collection(FirebaseConstants.usersCollection)
          .doc(uid)
          .collection(FirebaseConstants.walletsCollection)
          .doc(fundId)
          .get();

      if (!doc.exists) {
        return Left(const NotFoundFailure('Wallet not found'));
      }

      final wallet = WalletModel.fromJson(doc.data()!);
      return Right(wallet);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to get wallet'));
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<WalletModel>>> getUserWallets(String uid) async {
    try {
      final snapshot = await _firestore
          .collection(FirebaseConstants.usersCollection)
          .doc(uid)
          .collection(FirebaseConstants.walletsCollection)
          .get();

      final wallets = snapshot.docs
          .map((doc) => WalletModel.fromJson(doc.data()))
          .toList();

      return Right(wallets);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to get wallets'));
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> updateWalletBalance({
    required String uid,
    required String fundId,
    required double amount,
  }) async {
    try {
      await _firestore
          .collection(FirebaseConstants.usersCollection)
          .doc(uid)
          .collection(FirebaseConstants.walletsCollection)
          .doc(fundId)
          .update({
        FirebaseConstants.balance: FieldValue.increment(amount),
        FirebaseConstants.updatedAt: FieldValue.serverTimestamp(),
      });

      return const Right(null);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to update wallet balance'));
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> suspendWallet({
    required String uid,
    required String fundId,
  }) async {
    try {
      await _firestore
          .collection(FirebaseConstants.usersCollection)
          .doc(uid)
          .collection(FirebaseConstants.walletsCollection)
          .doc(fundId)
          .update({
        FirebaseConstants.status: 'suspended',
        FirebaseConstants.updatedAt: FieldValue.serverTimestamp(),
      });

      return const Right(null);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to suspend wallet'));
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Map<String, dynamic>>>> getSuspendedWallets() async {
    try {
      // Get all users
      final usersSnapshot = await _firestore
          .collection(FirebaseConstants.usersCollection)
          .get();

      final suspendedWallets = <Map<String, dynamic>>[];

      // Check each user's wallets
      for (final userDoc in usersSnapshot.docs) {
        final walletsSnapshot = await userDoc.reference
            .collection(FirebaseConstants.walletsCollection)
            .where(FirebaseConstants.status, isEqualTo: 'suspended')
            .get();

        for (final walletDoc in walletsSnapshot.docs) {
          suspendedWallets.add({
            'uid': userDoc.id,
            'wallet': WalletModel.fromJson(walletDoc.data()),
          });
        }
      }

      return Right(suspendedWallets);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to get suspended wallets'));
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Stream<Either<Failure, FundModel>> watchFund(String fundId) {
    try {
      return _firestore
          .collection(FirebaseConstants.fundsCollection)
          .doc(fundId)
          .snapshots()
          .map((doc) {
        if (!doc.exists) {
          return Left(const NotFoundFailure('Fund not found'));
        }
        final fund = FundModel.fromJson(doc.data()!);
        return Right(fund);
      });
    } catch (e) {
      return Stream.value(Left(GeneralFailure(e.toString())));
    }
  }
}
