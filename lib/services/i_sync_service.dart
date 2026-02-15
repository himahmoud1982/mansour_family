import 'package:fpdart/fpdart.dart';
import 'package:mansour_family/core/error/failures.dart';

/// Interface for Sync Service
/// Handles offline/online data synchronization without Cloud Functions
/// Ensures data consistency using client-side automation
abstract class ISyncService {
  /// Initialize sync service and set up Firestore listeners
  Future<Either<Failure, void>> initialize();

  /// Sync pending offline operations to Firestore
  /// Processes queued actions from Hive when connection is restored
  Future<Either<Failure, void>> syncPendingOperations();

  /// Add operation to offline queue
  /// Stores action in Hive for later sync when online
  Future<Either<Failure, void>> queueOfflineOperation({
    required String collection,
    required String operation, // 'create', 'update', 'delete'
    required Map<String, dynamic> data,
    String? documentId,
  });

  /// Subscribe to real-time updates for a collection
  /// Maintains local cache in sync with Firestore
  Stream<Either<Failure, List<Map<String, dynamic>>>> watchCollection({
    required String collection,
    Map<String, dynamic>? filters,
  });

  /// Subscribe to real-time updates for a document
  Stream<Either<Failure, Map<String, dynamic>?>> watchDocument({
    required String collection,
    required String documentId,
  });

  /// Resolve conflicts using last-write-wins strategy
  /// Compares timestamps and keeps the most recent version
  Future<Either<Failure, void>> resolveConflict({
    required String collection,
    required String documentId,
    required Map<String, dynamic> localData,
    required Map<String, dynamic> remoteData,
  });

  /// Clear all pending offline operations
  Future<Either<Failure, void>> clearPendingOperations();

  /// Get sync status
  bool get isOnline;
  int get pendingOperationsCount;
}
