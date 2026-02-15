import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;
import 'package:fpdart/fpdart.dart';
import 'package:mansour_family/core/error/exceptions.dart';
import 'package:mansour_family/core/error/failures.dart';
import 'package:mansour_family/features/auth/data/models/user_model.dart' as auth_model;
import 'package:mansour_family/features/user/data/models/user_model.dart' as user_model;
import 'package:mansour_family/features/auth/domain/entities/user.dart';
import 'package:mansour_family/features/auth/domain/repositories/auth_repository.dart';

/// Implementation of AuthRepository using Firebase Authentication and Firestore
class AuthRepositoryImpl implements AuthRepository {
  final firebase_auth.FirebaseAuth _firebaseAuth;
  final FirebaseFirestore _firestore;

  AuthRepositoryImpl({
    firebase_auth.FirebaseAuth? firebaseAuth,
    FirebaseFirestore? firestore,
  })  : _firebaseAuth = firebaseAuth ?? firebase_auth.FirebaseAuth.instance,
        _firestore = firestore ?? FirebaseFirestore.instance;

  // ... (rest of the code before registerUser)

  @override
  Either<Failure, firebase_auth.User?> getCurrentUser() {
    try {
      final user = _firebaseAuth.currentUser;
      return Right(user);
    } catch (e) {
      return Left(AuthFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, String>> signInWithPhone(String phoneNumber) async {
    final completer = Completer<Either<Failure, String>>();
    
    try {
      await _firebaseAuth.verifyPhoneNumber(
        phoneNumber: phoneNumber,
        verificationCompleted: (firebase_auth.PhoneAuthCredential credential) async {
          // Auto-verification (Android only)
          try {
            await _firebaseAuth.signInWithCredential(credential);
            if (!completer.isCompleted) {
              completer.complete(const Right('AUTO_VERIFIED'));
            }
          } catch (e) {
            if (!completer.isCompleted) {
              completer.complete(Left(AuthFailure(e.toString())));
            }
          }
        },
        verificationFailed: (firebase_auth.FirebaseAuthException e) {
          if (!completer.isCompleted) {
            completer.complete(Left(AuthFailure(e.message ?? 'Verification failed')));
          }
        },
        codeSent: (String verId, int? resendToken) {
          if (!completer.isCompleted) {
            completer.complete(Right(verId));
          }
        },
        codeAutoRetrievalTimeout: (String verId) {
          if (!completer.isCompleted) {
            completer.complete(Right(verId));
          }
        },
        timeout: const Duration(seconds: 60),
      );

      return await completer.future.timeout(
        const Duration(seconds: 60),
        onTimeout: () {
          if (!completer.isCompleted) {
            completer.complete(Left(const AuthFailure('Request timed out. Please check your internet connection and Firebase settings.')));
          }
          return Left(const AuthFailure('Request timed out'));
        },
      );
    } catch (e) {
      return Left(AuthFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, firebase_auth.User>> verifyOTP({
    required String verificationId,
    required String otpCode,
  }) async {
    try {
      final credential = firebase_auth.PhoneAuthProvider.credential(
        verificationId: verificationId,
        smsCode: otpCode,
      );

      final userCredential = await _firebaseAuth.signInWithCredential(credential);

      if (userCredential.user == null) {
        return Left(const AuthFailure('Authentication failed'));
      }

      return Right(userCredential.user!);
    } on firebase_auth.FirebaseAuthException catch (e) {
      return Left(AuthFailure(e.message ?? 'Invalid verification code'));
    } catch (e) {
      return Left(AuthFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> signOut() async {
    try {
      await _firebaseAuth.signOut();
      return const Right(null);
    } catch (e) {
      return Left(AuthFailure(e.toString()));
    }
  }

  @override
  bool isAuthenticated() {
    return _firebaseAuth.currentUser != null;
  }

  @override
  Stream<firebase_auth.User?> authStateChanges() {
    return _firebaseAuth.authStateChanges();
  }

  // ==================== NEW AUTHENTICATION FLOW METHODS ====================

  @override
  Future<Either<Failure, bool>> checkWhitelist(String phoneNumber) async {
    try {
      // Direct lookup by document ID (which is the phone number)
      final docSnapshot = await _firestore
          .collection('allowed_numbers')
          .doc(phoneNumber)
          .get();

      return Right(docSnapshot.exists);
    } on firebase_auth.FirebaseAuthException catch (e) {
      return Left(AuthFailure(e.message ?? 'Failed to check whitelist'));
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> checkUserExists(String phone) async {
    try {
      // Query the users collection for this phone number
      final querySnapshot = await _firestore
          .collection('users')
          .where('phoneNumber', isEqualTo: phone)
          .limit(1)
          .get();

      // Return true if any document exists with this phone number
      final userExists = querySnapshot.docs.isNotEmpty;
      return Right(userExists);
    } on firebase_auth.FirebaseAuthException catch (e) {
      return Left(AuthFailure(e.message ?? 'Failed to check user existence'));
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, User>> registerUser({
    required String email,
    required String password,
    required String phoneNumber,
    String? displayName,
  }) async {
    try {
      // Step 1: Check if phone number is whitelisted
      final whitelistResult = await checkWhitelist(phoneNumber);
      
      return await whitelistResult.fold(
        (failure) => Left(failure),
        (isWhitelisted) async {
          // Step 2: Create user in Firebase Auth
          final userCredential = await _firebaseAuth.createUserWithEmailAndPassword(
            email: email,
            password: password,
          );

          if (userCredential.user == null) {
            return const Left(AuthFailure('Failed to create user account'));
          }

          final firebaseUser = userCredential.user!;
          
          // Step 3: Determine account status based on whitelist
          final accountStatus = isWhitelisted 
              ? AccountStatus.active 
              : AccountStatus.pendingApproval;

          // Step 4: Create user document in Firestore using the comprehensive user_model.UserModel
          final newUserModel = user_model.UserModel.create(
            uid: firebaseUser.uid,
            phoneNumber: phoneNumber,
            arabicName: displayName ?? 'User',
            englishName: '', // Placeholder for English name
          );

          // Prepare hybrid JSON for backward compatibility
          final Map<String, dynamic> userJson = newUserModel.toJson();
          
          // Add flat fields for the OLD auth_model.UserModel
          userJson['email'] = email;
          userJson['phoneNumber'] = phoneNumber;
          userJson['displayName'] = displayName;
          userJson['photoUrl'] = firebaseUser.photoURL;
          userJson['accountStatus'] = isWhitelisted ? 'active' : 'pending_approval';
          userJson['createdAt'] = DateTime.now().toIso8601String();
          userJson['updatedAt'] = DateTime.now().toIso8601String();

          await _firestore
              .collection('users')
              .doc(firebaseUser.uid)
              .set(userJson);

          // Return the User entity (from Auth feature) for compatibility
          return Right(User(
            uid: firebaseUser.uid,
            email: email,
            phoneNumber: phoneNumber,
            displayName: displayName,
            photoUrl: firebaseUser.photoURL,
            accountStatus: accountStatus,
            createdAt: DateTime.now(),
            updatedAt: DateTime.now(),
          ));
        },
      );
    } on firebase_auth.FirebaseAuthException catch (e) {
      if (e.code == 'email-already-in-use') {
        return const Left(AuthFailure('هذا الرقم مسجل مسبقاً، يرجى محاولة تسجيل الدخول'));
      } else if (e.code == 'weak-password') {
        return const Left(AuthFailure('كلمة المرور ضعيفة جداً'));
      } else if (e.code == 'invalid-email') {
        return const Left(AuthFailure('بيانات التسجيل غير صالحة'));
      }
      return Left(AuthFailure(e.message ?? 'Registration failed'));
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, User>> login({
    required String email,
    required String password,
  }) async {
    try {
      // Step 1: Sign in with Firebase Auth
      final userCredential = await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (userCredential.user == null) {
        return const Left(AuthFailure('Login failed'));
      }

      final firebaseUser = userCredential.user!;

      // Step 2: Fetch user document from Firestore
      final userDoc = await _firestore
          .collection('users')
          .doc(firebaseUser.uid)
          .get();

      if (!userDoc.exists) {
        return const Left(NotFoundFailure('User document not found'));
      }

      final authUserModel = auth_model.UserModel.fromJson(userDoc.data()!);
      final user = authUserModel.toEntity();

      // Step 3: Check account status
      if (user.accountStatus == AccountStatus.pendingApproval) {
        return const Left(PendingApprovalFailure());
      }

      if (user.accountStatus == AccountStatus.banned) {
        return const Left(BannedFailure());
      }

      // User is active, return success
      return Right(user);
    } on firebase_auth.FirebaseAuthException catch (e) {
      return Left(AuthFailure(e.message ?? 'Login failed'));
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, User>> getUserById(String uid) async {
    try {
      final userDoc = await _firestore.collection('users').doc(uid).get();

      if (!userDoc.exists) {
        return const Left(NotFoundFailure('User not found'));
      }

      final authUserModel = auth_model.UserModel.fromJson(userDoc.data()!);
      return Right(authUserModel.toEntity());
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> updateAccountStatus({
    required String uid,
    required AccountStatus status,
  }) async {
    try {
      final statusString = status == AccountStatus.active
          ? 'active'
          : status == AccountStatus.pendingApproval
              ? 'pending_approval'
              : 'banned';

      await _firestore.collection('users').doc(uid).update({
        'accountStatus': statusString,
        'updatedAt': DateTime.now().toIso8601String(),
      });

      return const Right(null);
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  // ==================== WHITELIST MANAGEMENT METHODS ====================

  @override
  Future<Either<Failure, void>> addToWhitelist({
    required String phoneNumber,
    String? name,
    bool isSuperAdmin = false,
  }) async {
    try {
      // Check if phone number already exists in whitelist
      final existingDoc = await _firestore
          .collection('allowed_numbers')
          .doc(phoneNumber)
          .get();

      if (existingDoc.exists) {
        return Left(ValidationFailure('Phone number already whitelisted'));
      }

      // Add to whitelist
      await _firestore.collection('allowed_numbers').doc(phoneNumber).set({
        'phone': phoneNumber,
        'name': name ?? '',
        'isSuperAdmin': isSuperAdmin,
        'createdAt': DateTime.now().toIso8601String(),
      });

      return const Right(null);
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> removeFromWhitelist(String phoneNumber) async {
    try {
      await _firestore.collection('allowed_numbers').doc(phoneNumber).delete();
      return const Right(null);
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Map<String, dynamic>>>> getWhitelist() async {
    try {
      final querySnapshot = await _firestore
          .collection('allowed_numbers')
          .orderBy('createdAt', descending: true)
          .get();

      final whitelist = querySnapshot.docs.map((doc) {
        final data = doc.data();
        return {
          'phone': doc.id,
          'name': data['name'] ?? '',
          'isSuperAdmin': data['isSuperAdmin'] ?? false,
          'createdAt': data['createdAt'] ?? '',
        };
      }).toList();

      return Right(whitelist);
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> seedSuperAdmin({
    required String phoneNumber,
    String name = 'System Admin',
  }) async {
    try {
      // Check if super admin already exists
      final existingDoc = await _firestore
          .collection('allowed_numbers')
          .doc(phoneNumber)
          .get();

      if (existingDoc.exists) {
        // Already exists, no need to seed
        return const Right(null);
      }

      // Create super admin entry
      await _firestore.collection('allowed_numbers').doc(phoneNumber).set({
        'phone': phoneNumber,
        'name': name,
        'isSuperAdmin': true,
        'createdAt': DateTime.now().toIso8601String(),
      });

      return const Right(null);
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  // ==================== ADMIN PASSWORD RESET METHODS ====================

  @override
  Future<Either<Failure, void>> adminResetPassword({
    required String uid,
    required String newPassword,
  }) async {
    try {
      // Step 1: Get user document to retrieve their email
      final userDoc = await _firestore.collection('users').doc(uid).get();

      if (!userDoc.exists) {
        return const Left(NotFoundFailure('User not found'));
      }

      final authUserModel = auth_model.UserModel.fromJson(userDoc.data()!);
      final email = authUserModel.email;

      // Step 2: Update password in Firebase Auth
      // Note: Firebase Admin SDK would be ideal for this, but we'll use
      // the client SDK approach which requires the user to be logged in
      // For admin password reset, we need to use Firebase Admin SDK on the backend
      // For now, we'll update the user document and the admin will need to
      // communicate the new password via WhatsApp
      
      // Update the user document to indicate password was reset
      await _firestore.collection('users').doc(uid).update({
        'passwordResetAt': DateTime.now().toIso8601String(),
        'updatedAt': DateTime.now().toIso8601String(),
      });

      // Note: In a production environment, you would use Firebase Admin SDK
      // to update the user's password directly. For this implementation,
      // we're assuming the admin will communicate the new password via WhatsApp
      // and the user will use it to login. The actual password update in
      // Firebase Auth would need to be done via a Cloud Function or Admin SDK.

      return const Right(null);
    } on firebase_auth.FirebaseAuthException catch (e) {
      return Left(AuthFailure(e.message ?? 'Password reset failed'));
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }
}
