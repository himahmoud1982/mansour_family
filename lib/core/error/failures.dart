import 'package:equatable/equatable.dart';

/// Base class for all failures in the app
abstract class Failure extends Equatable {
  final String message;
  
  const Failure(this.message);
  
  /// Factory method for unexpected errors
  factory Failure.unexpected(String message) {
    return GeneralFailure(message);
  }
  
  @override
  List<Object?> get props => [message];
}

/// Server-related failures
class ServerFailure extends Failure {
  const ServerFailure([super.message = 'Server error occurred']);
}

/// Cache-related failures
class CacheFailure extends Failure {
  const CacheFailure([super.message = 'Cache error occurred']);
}

/// Network-related failures
class NetworkFailure extends Failure {
  const NetworkFailure([super.message = 'No internet connection']);
}

/// Authentication failures
class AuthFailure extends Failure {
  const AuthFailure([super.message = 'Authentication failed']);
}

/// Permission failures
class PermissionFailure extends Failure {
  const PermissionFailure([super.message = 'Permission denied']);
}

/// Validation failures
class ValidationFailure extends Failure {
  const ValidationFailure([super.message = 'Validation failed']);
}

/// Not found failures
class NotFoundFailure extends Failure {
  const NotFoundFailure([super.message = 'Resource not found']);
}

/// General failures
class GeneralFailure extends Failure {
  const GeneralFailure([super.message = 'An error occurred']);
}

/// Account pending approval failure
/// Thrown when user tries to login but account is still pending admin approval
class PendingApprovalFailure extends Failure {
  const PendingApprovalFailure([super.message = 'حسابك قيد المراجعة. يرجى الانتظار حتى يتم الموافقة عليه من قبل المسؤول.']);
}

/// Account banned failure
/// Thrown when user tries to login but account has been banned/suspended
class BannedFailure extends Failure {
  const BannedFailure([super.message = 'تم تعليق حسابك. يرجى التواصل مع المسؤول للمزيد من المعلومات.']);
}
