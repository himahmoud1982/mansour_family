import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mansour_family/core/constants/firebase_constants.dart';
import 'package:mansour_family/core/error/exceptions.dart';
import 'package:mansour_family/core/error/failures.dart';
import 'package:mansour_family/features/user/data/models/user_model.dart';
import 'package:mansour_family/features/user/domain/repositories/user_repository.dart';

/// Implementation of UserRepository using Firestore
class UserRepositoryImpl implements UserRepository {
  final FirebaseFirestore _firestore;

  UserRepositoryImpl({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  @override
  Future<Either<Failure, UserModel>> getUserById(String uid) async {
    try {
      final doc = await _firestore
          .collection(FirebaseConstants.usersCollection)
          .doc(uid)
          .get();

      if (!doc.exists) {
        return Left(const NotFoundFailure('User not found'));
      }

      try {
        final user = UserModel.fromJson(doc.data()!);
        return Right(user);
      } catch (e) {
        // Fallback for legacy user data structure
        final data = doc.data()!;
        if (data.containsKey('phoneNumber')) {
          final legacyUser = UserModel.create(
            uid: uid,
            phoneNumber: data['phoneNumber'] as String,
            arabicName: (data['displayName'] as String?) ?? 'User',
            englishName: '',
          );
          return Right(legacyUser);
        }
        return Left(GeneralFailure('Failed to parse user data: $e'));
      }
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to get user'));
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> createUser(UserModel user) async {
    try {
      await _firestore
          .collection(FirebaseConstants.usersCollection)
          .doc(user.uid)
          .set(user.toJson());

      return const Right(null);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to create user'));
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> updateUser(UserModel user) async {
    try {
      await _firestore
          .collection(FirebaseConstants.usersCollection)
          .doc(user.uid)
          .update(user.toJson());

      return const Right(null);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to update user'));
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteUser(String uid) async {
    try {
      // Soft delete - update isDeleted flag
      await _firestore
          .collection(FirebaseConstants.usersCollection)
          .doc(uid)
          .update({
        '${FirebaseConstants.accessControl}.isDeleted': true,
        FirebaseConstants.deletedAt: FieldValue.serverTimestamp(),
      });

      return const Right(null);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to delete user'));
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<UserModel>>> getAllUsers() async {
    try {
      final snapshot = await _firestore
          .collection(FirebaseConstants.usersCollection)
          .where('${FirebaseConstants.accessControl}.isDeleted', isEqualTo: false)
          .get();

      final users = snapshot.docs
          .map((doc) => UserModel.fromJson(doc.data()))
          .toList();

      return Right(users);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to get users'));
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<UserModel>>> getUsersByRole(String role) async {
    try {
      final snapshot = await _firestore
          .collection(FirebaseConstants.usersCollection)
          .where('${FirebaseConstants.accessControl}.role', isEqualTo: role)
          .where('${FirebaseConstants.accessControl}.isDeleted', isEqualTo: false)
          .get();

      final users = snapshot.docs
          .map((doc) => UserModel.fromJson(doc.data()))
          .toList();

      return Right(users);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to get users by role'));
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<UserModel>>> searchUsersByName(String query) async {
    try {
      // Note: Firestore doesn't support full-text search natively
      // This is a simple implementation - consider using Algolia for production
      final snapshot = await _firestore
          .collection(FirebaseConstants.usersCollection)
          .where('${FirebaseConstants.accessControl}.isDeleted', isEqualTo: false)
          .get();

      final users = snapshot.docs
          .map((doc) => UserModel.fromJson(doc.data()))
          .where((user) =>
              user.basicInfo.fullName.ar.toLowerCase().contains(query.toLowerCase()) ||
              user.basicInfo.fullName.en.toLowerCase().contains(query.toLowerCase()))
          .toList();

      return Right(users);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to search users'));
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<UserModel>>> getPublicProfessionals() async {
    try {
      final snapshot = await _firestore
          .collection(FirebaseConstants.usersCollection)
          .where('${FirebaseConstants.professionalProfile}.isPublic', isEqualTo: true)
          .where('${FirebaseConstants.accessControl}.isDeleted', isEqualTo: false)
          .get();

      final users = snapshot.docs
          .map((doc) => UserModel.fromJson(doc.data()))
          .toList();

      return Right(users);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to get professionals'));
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<UserModel>>> getDonorsByBloodType(String bloodType) async {
    try {
      final snapshot = await _firestore
          .collection(FirebaseConstants.usersCollection)
          .where('${FirebaseConstants.medicalProfile}.${FirebaseConstants.bloodType}',
              isEqualTo: bloodType)
          .where('${FirebaseConstants.medicalProfile}.${FirebaseConstants.isDonor}',
              isEqualTo: true)
          .where('${FirebaseConstants.accessControl}.isDeleted', isEqualTo: false)
          .get();

      final users = snapshot.docs
          .map((doc) => UserModel.fromJson(doc.data()))
          .toList();

      return Right(users);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to get donors'));
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> updateMedicalProfile({
    required String uid,
    required Map<String, dynamic> medicalData,
  }) async {
    try {
      final updateData = <String, dynamic>{};
      medicalData.forEach((key, value) {
        updateData['${FirebaseConstants.medicalProfile}.$key'] = value;
      });

      await _firestore
          .collection(FirebaseConstants.usersCollection)
          .doc(uid)
          .update(updateData);

      return const Right(null);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to update medical profile'));
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Stream<Either<Failure, UserModel>> watchUser(String uid) {
    try {
      return _firestore
          .collection(FirebaseConstants.usersCollection)
          .doc(uid)
          .snapshots()
          .map((doc) {
        if (!doc.exists) {
          return Left(const NotFoundFailure('User not found'));
        }
        try {
          final user = UserModel.fromJson(doc.data()!);
          return Right(user);
        } catch (e) {
          // Fallback for legacy user data structure
          final data = doc.data()!;
          if (data.containsKey('phoneNumber')) {
            final legacyUser = UserModel.create(
              uid: uid,
              phoneNumber: data['phoneNumber'] as String,
              arabicName: (data['displayName'] as String?) ?? 'User',
              englishName: '',
            );
            return Right(legacyUser);
          }
          return Left(GeneralFailure('Failed to parse user data: $e'));
        }
      });
    } catch (e) {
      return Stream.value(Left(GeneralFailure(e.toString())));
    }
  }
}
