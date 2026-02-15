import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mansour_family/core/constants/firebase_constants.dart';
import 'package:mansour_family/core/error/failures.dart';
import 'package:mansour_family/features/funds/data/models/wallet_model.dart';
import 'package:mansour_family/features/funds/domain/repositories/fund_repository.dart';
import 'package:mansour_family/features/transactions/data/models/transaction_model.dart';
import 'package:mansour_family/features/transactions/domain/repositories/transaction_repository.dart';
import 'package:mansour_family/features/user/domain/repositories/user_repository.dart';

/// Implementation of TransactionRepository using Firestore
class TransactionRepositoryImpl implements TransactionRepository {
  final FirebaseFirestore _firestore;
  final FundRepository _fundRepository;
  final UserRepository _userRepository;

  TransactionRepositoryImpl({
    FirebaseFirestore? firestore,
    required FundRepository fundRepository,
    required UserRepository userRepository,
  })  : _firestore = firestore ?? FirebaseFirestore.instance,
        _fundRepository = fundRepository,
        _userRepository = userRepository;

  @override
  Future<Either<Failure, String>> createTransaction(
      TransactionModel transaction) async {
    try {
      final docRef = await _firestore
          .collection(FirebaseConstants.transactionsCollection)
          .add(transaction.toJson());

      return Right(docRef.id);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to create transaction'));
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, TransactionModel>> getTransactionById(
      String transactionId) async {
    try {
      final doc = await _firestore
          .collection(FirebaseConstants.transactionsCollection)
          .doc(transactionId)
          .get();

      if (!doc.exists) {
        return Left(const NotFoundFailure('Transaction not found'));
      }

      final transaction = TransactionModel.fromJson(doc.data()!);
      return Right(transaction);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to get transaction'));
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<TransactionModel>>> getUserTransactions(
      String uid) async {
    try {
      final snapshot = await _firestore
          .collection(FirebaseConstants.transactionsCollection)
          .where(FirebaseConstants.relatedUsers, arrayContains: uid)
          .orderBy(FirebaseConstants.createdAt, descending: true)
          .get();

      final transactions = snapshot.docs
          .map((doc) => TransactionModel.fromJson(doc.data()))
          .toList();

      return Right(transactions);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to get user transactions'));
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<TransactionModel>>> getPendingTransactions() async {
    try {
      final snapshot = await _firestore
          .collection(FirebaseConstants.transactionsCollection)
          .where(FirebaseConstants.transactionStatus, isEqualTo: 'pending')
          .orderBy(FirebaseConstants.createdAt, descending: true)
          .get();

      final transactions = snapshot.docs
          .map((doc) => TransactionModel.fromJson(doc.data()))
          .toList();

      return Right(transactions);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to get pending transactions'));
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> approveTransaction({
    required String transactionId,
    required String adminId,
  }) async {
    try {
      await _firestore.runTransaction((transaction) async {
        // Get transaction document
        final transactionDoc = await transaction.get(
          _firestore.collection(FirebaseConstants.transactionsCollection).doc(transactionId),
        );

        if (!transactionDoc.exists) {
          throw Exception('Transaction not found');
        }

        final transactionData = transactionDoc.data()!;
        final transactionType = transactionData[FirebaseConstants.transactionType] as String;
        final amount = transactionData[FirebaseConstants.amount] as double;
        final relatedUsers = transactionData[FirebaseConstants.relatedUsers] as List<dynamic>;
        final fundId = transactionData['fundId'] as String?;

        // Update transaction status
        transaction.update(
          _firestore.collection(FirebaseConstants.transactionsCollection).doc(transactionId),
          {
            FirebaseConstants.transactionStatus: 'approved',
            FirebaseConstants.performedBy: adminId,
            FirebaseConstants.updatedAt: FieldValue.serverTimestamp(),
          },
        );

        // Update wallet balance and fund balance atomically
        if (fundId != null && relatedUsers.isNotEmpty) {
          final userId = relatedUsers.first as String;
          final walletDocRef = _firestore
              .collection(FirebaseConstants.walletsCollection)
              .doc('${userId}_$fundId');

          // Get wallet document
          final walletDoc = await transaction.get(walletDocRef);

          if (walletDoc.exists) {
            // Calculate balance change based on transaction type
            double balanceChange = 0.0;
            double loanDebtChange = 0.0;
            
            if (transactionType == TransactionType.deposit.name) {
              balanceChange = amount;
            } else if (transactionType == TransactionType.payout.name ||
                       transactionType == TransactionType.loanRepayment.name) {
              balanceChange = -amount;
            } else if (transactionType == TransactionType.loanRequest.name) {
              // When loan is approved: increase wallet balance AND increase loan debt
              balanceChange = amount;
              loanDebtChange = amount;
            }

            // Update wallet balance
            transaction.update(walletDocRef, {
              FirebaseConstants.balance: FieldValue.increment(balanceChange),
              'loanDebt': FieldValue.increment(loanDebtChange),
              'stats.totalPaid': FieldValue.increment(balanceChange > 0 ? balanceChange : 0),
              'stats.lastPaymentDate': DateTime.now(),
            });

            // Update fund total balance
            final fundDocRef = _firestore.collection(FirebaseConstants.fundsCollection).doc(fundId);
            transaction.update(fundDocRef, {
              'financials.totalBalance': FieldValue.increment(balanceChange),
            });
          }
        }
      });

      return const Right(null);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to approve transaction'));
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> approveLoanWithSchedule({
    required String transactionId,
    required String adminId,
    required List<LoanScheduleItemModel> loanSchedule,
  }) async {
    try {
      await _firestore.runTransaction((transaction) async {
        // Get transaction document
        final transactionDoc = await transaction.get(
          _firestore.collection(FirebaseConstants.transactionsCollection).doc(transactionId),
        );

        if (!transactionDoc.exists) {
          throw Exception('Transaction not found');
        }

        final transactionData = transactionDoc.data()!;
        final transactionType = transactionData[FirebaseConstants.transactionType] as String;
        final amount = transactionData[FirebaseConstants.amount] as double;
        final relatedUsers = transactionData[FirebaseConstants.relatedUsers] as List<dynamic>;
        final fundId = transactionData['fundId'] as String?;

        // Validate transaction type
        if (transactionType != TransactionType.loanRequest.name) {
          throw Exception('Transaction is not a loan request');
        }

        // Update transaction status
        transaction.update(
          _firestore.collection(FirebaseConstants.transactionsCollection).doc(transactionId),
          {
            FirebaseConstants.transactionStatus: 'approved',
            FirebaseConstants.performedBy: adminId,
            FirebaseConstants.updatedAt: FieldValue.serverTimestamp(),
          },
        );

        // Update wallet balance, loan debt, and loan schedule atomically
        if (fundId != null && relatedUsers.isNotEmpty) {
          final userId = relatedUsers.first as String;
          final walletDocRef = _firestore
              .collection(FirebaseConstants.walletsCollection)
              .doc('${userId}_$fundId');

          // Get wallet document
          final walletDoc = await transaction.get(walletDocRef);

          if (walletDoc.exists) {
            // Convert loan schedule to JSON for Firestore
            final loanScheduleJson = loanSchedule.map((item) => item.toJson()).toList();

            // Update wallet balance, loan debt, and loan schedule
            transaction.update(walletDocRef, {
              FirebaseConstants.balance: FieldValue.increment(amount),
              'loanDebt': FieldValue.increment(amount),
              'loanSchedule': loanScheduleJson,
              'stats.totalPaid': FieldValue.increment(amount),
              'stats.lastPaymentDate': DateTime.now(),
            });

            // Update fund total balance
            final fundDocRef = _firestore.collection(FirebaseConstants.fundsCollection).doc(fundId);
            transaction.update(fundDocRef, {
              'financials.totalBalance': FieldValue.increment(amount),
              'financials.totalDebt': FieldValue.increment(amount),
            });
          }
        }
      });

      return const Right(null);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to approve loan'));
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> rejectTransaction({
    required String transactionId,
    required String adminId,
    required String reason,
  }) async {
    try {
      await _firestore
          .collection(FirebaseConstants.transactionsCollection)
          .doc(transactionId)
          .update({
        FirebaseConstants.transactionStatus: 'rejected',
        'rejectionReason': reason,
        FirebaseConstants.performedBy: adminId,
        FirebaseConstants.updatedAt: FieldValue.serverTimestamp(),
      });

      return const Right(null);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to reject transaction'));
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<TransactionModel>>> getTransactionsByFund(
      String fundId) async {
    try {
      final snapshot = await _firestore
          .collection(FirebaseConstants.transactionsCollection)
          .where('fundId', isEqualTo: fundId)
          .orderBy(FirebaseConstants.createdAt, descending: true)
          .get();

      final transactions = snapshot.docs
          .map((doc) => TransactionModel.fromJson(doc.data()))
          .toList();

      return Right(transactions);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to get fund transactions'));
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<TransactionModel>>> getTransactionsByType(
      TransactionType type) async {
    try {
      final snapshot = await _firestore
          .collection(FirebaseConstants.transactionsCollection)
          .where(FirebaseConstants.transactionType, isEqualTo: type.name)
          .orderBy(FirebaseConstants.createdAt, descending: true)
          .get();

      final transactions = snapshot.docs
          .map((doc) => TransactionModel.fromJson(doc.data()))
          .toList();

      return Right(transactions);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to get transactions by type'));
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Stream<Either<Failure, List<TransactionModel>>> watchPendingTransactions() {
    try {
      return _firestore
          .collection(FirebaseConstants.transactionsCollection)
          .where(FirebaseConstants.transactionStatus, isEqualTo: 'pending')
          .orderBy(FirebaseConstants.createdAt, descending: true)
          .snapshots()
          .map((snapshot) {
        final transactions = snapshot.docs
            .map((doc) => TransactionModel.fromJson(doc.data()))
            .toList();
        return Right(transactions);
      });
    } catch (e) {
      return Stream.value(Left(GeneralFailure(e.toString())));
    }
  }

  @override
  Future<Either<Failure, List<String>>> createBatchTransactions(
    List<TransactionModel> transactions,
  ) async {
    try {
      if (transactions.isEmpty) {
        return const Right([]);
      }

      final batch = _firestore.batch();
      final transactionIds = <String>[];
      final collectionRef = _firestore.collection(FirebaseConstants.transactionsCollection);

      for (final transaction in transactions) {
        final docRef = collectionRef.doc();
        batch.set(docRef, transaction.toJson());
        transactionIds.add(docRef.id);
      }

      await batch.commit();
      return Right(transactionIds);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to create batch transactions'));
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, int>> batchDeductMonthlySubscription({
    required String fundId,
    required String adminId,
    int? month,
    int? year,
  }) async {
    try {
      // Get fund details to determine monthly fee
      final fundResult = await _fundRepository.getFundById(fundId);
      
      return fundResult.fold(
        (failure) => Left(failure),
        (fund) async {
          final monthlyFee = fund.rules.monthlyFee;
          final now = DateTime.now();
          final targetMonth = month ?? now.month;
          final targetYear = year ?? now.year;

          // Get all users
          final usersResult = await _userRepository.getAllUsers();

          return usersResult.fold(
            (failure) => Left(failure),
            (users) async {
              // Filter active users
              final activeUsers = users.where((user) {
                final accessControl = user.accessControl;
                return !accessControl.isSuspended && !accessControl.isDeleted;
              }).toList();

              if (activeUsers.isEmpty) {
                return const Right(0);
              }

              // Prepare batch operations
              final batch = _firestore.batch();
              final transactionsCollection = _firestore.collection(FirebaseConstants.transactionsCollection);
              final walletsCollection = _firestore.collection(FirebaseConstants.walletsCollection);
              final fundsCollection = _firestore.collection(FirebaseConstants.fundsCollection);

              int affectedUsers = 0;
              final now = DateTime.now();

              for (final user in activeUsers) {
                // Check if user has an active wallet for this fund
                final walletResult = await _fundRepository.getUserWallet(
                  uid: user.uid,
                  fundId: fundId,
                );

                final shouldDeduct = walletResult.fold(
                  (failure) => false,
                  (wallet) => wallet.status == WalletStatus.active,
                );

                if (shouldDeduct) {
                  // Create transaction record
                  final transactionRef = transactionsCollection.doc();
                  batch.set(transactionRef, {
                    'transactionId': transactionRef.id,
                    'type': TransactionType.monthlyFeeDeduction.name,
                    'amount': monthlyFee,
                    'status': TransactionStatus.approved.name,
                    'relatedUsers': [user.uid],
                    'performedBy': adminId,
                    'fundId': fundId,
                    'createdAt': now,
                    'updatedAt': now,
                  });

                  // Update wallet balance
                  final walletDocRef = walletsCollection.doc('${user.uid}_$fundId');
                  batch.update(walletDocRef, {
                    'balance': FieldValue.increment(-monthlyFee),
                    'stats.totalPaid': FieldValue.increment(monthlyFee),
                    'stats.lastPaymentDate': now,
                  });

                  // Update fund total balance
                  final fundDocRef = fundsCollection.doc(fundId);
                  batch.update(fundDocRef, {
                    'financials.totalBalance': FieldValue.increment(monthlyFee),
                  });

                  affectedUsers++;
                }
              }

              if (affectedUsers > 0) {
                await batch.commit();
              }

              return Right(affectedUsers);
            },
          );
        },
      );
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to batch deduct monthly subscription'));
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, int>> batchApproveTransactions({
    required List<String> transactionIds,
    required String adminId,
  }) async {
    try {
      if (transactionIds.isEmpty) {
        return const Right(0);
      }

      int approvedCount = 0;

      for (final transactionId in transactionIds) {
        await _firestore.runTransaction((transaction) async {
          // Get transaction document
          final transactionDoc = await transaction.get(
            _firestore.collection(FirebaseConstants.transactionsCollection).doc(transactionId),
          );

          if (!transactionDoc.exists) {
            return; // Skip non-existent transactions
          }

          final transactionData = transactionDoc.data()!;
          final transactionType = transactionData[FirebaseConstants.transactionType] as String;
          final amount = transactionData[FirebaseConstants.amount] as double;
          final relatedUsers = transactionData[FirebaseConstants.relatedUsers] as List<dynamic>;
          final fundId = transactionData['fundId'] as String?;

          // Update transaction status
          transaction.update(
            _firestore.collection(FirebaseConstants.transactionsCollection).doc(transactionId),
            {
              FirebaseConstants.transactionStatus: 'approved',
              FirebaseConstants.performedBy: adminId,
              FirebaseConstants.updatedAt: FieldValue.serverTimestamp(),
            },
          );

          // Update wallet balance and fund balance atomically
          if (fundId != null && relatedUsers.isNotEmpty) {
            final userId = relatedUsers.first as String;
            final walletDocRef = _firestore
                .collection(FirebaseConstants.walletsCollection)
                .doc('${userId}_$fundId');

            // Get wallet document
            final walletDoc = await transaction.get(walletDocRef);

            if (walletDoc.exists) {
              // Calculate balance change based on transaction type
              double balanceChange = 0.0;
              double loanDebtChange = 0.0;
              
              if (transactionType == TransactionType.deposit.name) {
                balanceChange = amount;
              } else if (transactionType == TransactionType.payout.name ||
                         transactionType == TransactionType.loanRepayment.name) {
                balanceChange = -amount;
              } else if (transactionType == TransactionType.loanRequest.name) {
                // When loan is approved: increase wallet balance AND increase loan debt
                balanceChange = amount;
                loanDebtChange = amount;
              }

              // Update wallet balance
              transaction.update(walletDocRef, {
                FirebaseConstants.balance: FieldValue.increment(balanceChange),
                'loanDebt': FieldValue.increment(loanDebtChange),
                'stats.totalPaid': FieldValue.increment(balanceChange > 0 ? balanceChange : 0),
                'stats.lastPaymentDate': DateTime.now(),
              });

              // Update fund total balance
              final fundDocRef = _firestore.collection(FirebaseConstants.fundsCollection).doc(fundId);
              transaction.update(fundDocRef, {
                'financials.totalBalance': FieldValue.increment(balanceChange),
              });
            }
          }

          approvedCount++;
        });
      }

      return Right(approvedCount);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to batch approve transactions'));
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, int>> batchRejectTransactions({
    required List<String> transactionIds,
    required String adminId,
    required String reason,
  }) async {
    try {
      if (transactionIds.isEmpty) {
        return const Right(0);
      }

      final batch = _firestore.batch();
      final collectionRef = _firestore.collection(FirebaseConstants.transactionsCollection);

      for (final transactionId in transactionIds) {
        final docRef = collectionRef.doc(transactionId);
        batch.update(docRef, {
          FirebaseConstants.transactionStatus: 'rejected',
          'rejectionReason': reason,
          FirebaseConstants.performedBy: adminId,
          FirebaseConstants.updatedAt: FieldValue.serverTimestamp(),
        });
      }

      await batch.commit();
      return Right(transactionIds.length);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to batch reject transactions'));
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<TransactionModel>>> getConsecutiveContributions({
    required String uid,
    String? fundId,
  }) async {
    try {
      // Build query for user's transactions
      var query = _firestore
          .collection(FirebaseConstants.transactionsCollection)
          .where(FirebaseConstants.relatedUsers, arrayContains: uid)
          .where(FirebaseConstants.transactionType, isEqualTo: TransactionType.deposit.name)
          .where(FirebaseConstants.transactionStatus, isEqualTo: TransactionStatus.approved.name)
          .orderBy(FirebaseConstants.createdAt, descending: true);

      // Filter by fund if provided
      if (fundId != null) {
        query = query.where('fundId', isEqualTo: fundId);
      }

      final snapshot = await query.get();

      final transactions = snapshot.docs
          .map((doc) => TransactionModel.fromJson(doc.data()))
          .toList();

      return Right(transactions);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to get consecutive contributions'));
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, String>> createSystemTransaction(
    TransactionModel transaction,
  ) async {
    try {
      String transactionId = '';
      
      await _firestore.runTransaction((transactionOp) async {
        // Create transaction document
        final docRef = _firestore
            .collection(FirebaseConstants.transactionsCollection)
            .doc();
        
        transactionId = docRef.id;
        
        // Set transaction with auto-approved status
        transactionOp.set(docRef, {
          ...transaction.toJson(),
          'transactionId': transactionId,
          FirebaseConstants.transactionStatus: TransactionStatus.approved.name,
          FirebaseConstants.createdAt: FieldValue.serverTimestamp(),
          FirebaseConstants.updatedAt: FieldValue.serverTimestamp(),
        });

        // Update wallet balance atomically
        final relatedUsers = transaction.relatedUsers;
        final fundId = transaction.fundId;
        final amount = transaction.amount;
        final transactionType = transaction.type;

        if (fundId != null && relatedUsers.isNotEmpty) {
          final userId = relatedUsers.first;
          final walletDocRef = _firestore
              .collection(FirebaseConstants.walletsCollection)
              .doc('${userId}_$fundId');

          // Get wallet document
          final walletDoc = await transactionOp.get(walletDocRef);

          if (walletDoc.exists) {
            // Calculate balance change based on transaction type
            double balanceChange = 0.0;
            double loanDebtChange = 0.0;
            
            if (transactionType == TransactionType.deposit.name) {
              balanceChange = amount;
            } else if (transactionType == TransactionType.payout.name ||
                       transactionType == TransactionType.monthlyFeeDeduction.name) {
              balanceChange = -amount;
            } else if (transactionType == TransactionType.loanRepayment.name) {
              // When repaying loan: deduct from wallet balance AND deduct from loan debt
              balanceChange = -amount;
              loanDebtChange = -amount;
            }

            // Update wallet balance
            transactionOp.update(walletDocRef, {
              FirebaseConstants.balance: FieldValue.increment(balanceChange),
              'loanDebt': FieldValue.increment(loanDebtChange),
              'stats.totalPaid': FieldValue.increment(balanceChange > 0 ? balanceChange : 0),
              'stats.lastPaymentDate': DateTime.now(),
            });

            // Update fund total balance
            final fundDocRef = _firestore.collection(FirebaseConstants.fundsCollection).doc(fundId);
            transactionOp.update(fundDocRef, {
              'financials.totalBalance': FieldValue.increment(balanceChange),
            });
          }
        }
      });

      return Right(transactionId);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to create system transaction'));
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<TransactionModel>>> getLastPayments({
    required String uid,
    required int limit,
    String? fundId,
    TransactionType? transactionType,
  }) async {
    try {
      // Build query for user's transactions
      var query = _firestore
          .collection(FirebaseConstants.transactionsCollection)
          .where(FirebaseConstants.relatedUsers, arrayContains: uid)
          .orderBy(FirebaseConstants.createdAt, descending: true)
          .limit(limit);

      // Filter by fund if provided
      if (fundId != null) {
        query = query.where('fundId', isEqualTo: fundId);
      }

      // Filter by transaction type if provided
      if (transactionType != null) {
        query = query.where(FirebaseConstants.transactionType, isEqualTo: transactionType.name);
      }

      final snapshot = await query.get();

      final transactions = snapshot.docs
          .map((doc) => TransactionModel.fromJson(doc.data()))
          .toList();

      return Right(transactions);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to get last payments'));
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }
}
