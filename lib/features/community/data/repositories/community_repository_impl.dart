import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mansour_family/core/constants/firebase_constants.dart';
import 'package:mansour_family/core/error/failures.dart';
import 'package:mansour_family/features/community/data/models/event_model.dart';
import 'package:mansour_family/features/community/data/models/poll_model.dart';
import 'package:mansour_family/features/community/data/models/announcement_model.dart';
import 'package:mansour_family/features/community/data/models/heritage_model.dart';
import 'package:mansour_family/features/community/domain/repositories/community_repository.dart';

/// Implementation of CommunityRepository using Firestore
class CommunityRepositoryImpl implements CommunityRepository {
  final FirebaseFirestore _firestore;

  CommunityRepositoryImpl({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  // ========== Events ==========
  
  @override
  Future<Either<Failure, List<EventModel>>> getAllEvents() async {
    try {
      final snapshot = await _firestore
          .collection(FirebaseConstants.eventsCollection)
          .orderBy('date', descending: true)
          .get();

      final events = snapshot.docs
          .map((doc) => EventModel.fromJson(doc.data()))
          .toList();

      return Right(events);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to get events'));
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, EventModel>> getEventById(String eventId) async {
    try {
      final doc = await _firestore
          .collection(FirebaseConstants.eventsCollection)
          .doc(eventId)
          .get();

      if (!doc.exists) {
        return Left(const NotFoundFailure('Event not found'));
      }

      final event = EventModel.fromJson(doc.data()!);
      return Right(event);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to get event'));
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> createEvent(EventModel event) async {
    try {
      await _firestore
          .collection(FirebaseConstants.eventsCollection)
          .doc(event.eventId)
          .set(event.toJson());

      return const Right(null);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to create event'));
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> addAttendee(String eventId, String uid) async {
    try {
      await _firestore
          .collection(FirebaseConstants.eventsCollection)
          .doc(eventId)
          .update({
        'attendees': FieldValue.arrayUnion([uid]),
      });

      return const Right(null);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to add attendee'));
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  // ========== Polls ==========

  @override
  Future<Either<Failure, List<PollModel>>> getActivePolls() async {
    try {
      final snapshot = await _firestore
          .collection(FirebaseConstants.pollsCollection)
          .where('isActive', isEqualTo: true)
          .orderBy(FirebaseConstants.createdAt, descending: true)
          .get();

      final polls = snapshot.docs
          .map((doc) => PollModel.fromJson(doc.data()))
          .toList();

      return Right(polls);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to get polls'));
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, PollModel>> getPollById(String pollId) async {
    try {
      final doc = await _firestore
          .collection(FirebaseConstants.pollsCollection)
          .doc(pollId)
          .get();

      if (!doc.exists) {
        return Left(const NotFoundFailure('Poll not found'));
      }

      final poll = PollModel.fromJson(doc.data()!);
      return Right(poll);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to get poll'));
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> createPoll(PollModel poll) async {
    try {
      await _firestore
          .collection(FirebaseConstants.pollsCollection)
          .doc(poll.pollId)
          .set(poll.toJson());

      return const Right(null);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to create poll'));
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> votePoll({
    required String pollId,
    required String uid,
    required int optionIndex,
  }) async {
    try {
      await _firestore
          .collection(FirebaseConstants.pollsCollection)
          .doc(pollId)
          .update({
        'votes.$uid': optionIndex,
      });

      return const Right(null);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to vote'));
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> closePoll(String pollId) async {
    try {
      await _firestore
          .collection(FirebaseConstants.pollsCollection)
          .doc(pollId)
          .update({
        'isActive': false,
        'closedAt': FieldValue.serverTimestamp(),
      });

      return const Right(null);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to close poll'));
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  // ========== Announcements ==========

  @override
  Future<Either<Failure, List<AnnouncementModel>>> getAllAnnouncements() async {
    try {
      final snapshot = await _firestore
          .collection(FirebaseConstants.announcementsCollection)
          .orderBy(FirebaseConstants.createdAt, descending: true)
          .get();

      final announcements = snapshot.docs
          .map((doc) => AnnouncementModel.fromJson(doc.data()))
          .toList();

      return Right(announcements);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to get announcements'));
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> createAnnouncement(
      AnnouncementModel announcement) async {
    try {
      await _firestore
          .collection(FirebaseConstants.announcementsCollection)
          .doc(announcement.announcementId)
          .set(announcement.toJson());

      return const Right(null);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to create announcement'));
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> incrementInteraction(String announcementId) async {
    try {
      await _firestore
          .collection(FirebaseConstants.announcementsCollection)
          .doc(announcementId)
          .update({
        'interactionCount': FieldValue.increment(1),
      });

      return const Right(null);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to increment interaction'));
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  // ========== Heritage ==========

  @override
  Future<Either<Failure, List<HeritageModel>>> getAllHeritage() async {
    try {
      final snapshot = await _firestore
          .collection(FirebaseConstants.heritageCollection)
          .orderBy(FirebaseConstants.createdAt, descending: true)
          .get();

      final heritage = snapshot.docs
          .map((doc) => HeritageModel.fromJson(doc.data()))
          .toList();

      return Right(heritage);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to get heritage'));
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> createHeritage(HeritageModel heritage) async {
    try {
      await _firestore
          .collection(FirebaseConstants.heritageCollection)
          .doc(heritage.heritageId)
          .set(heritage.toJson());

      return const Right(null);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to create heritage'));
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> updateHeritage(HeritageModel heritage) async {
    try {
      await _firestore
          .collection(FirebaseConstants.heritageCollection)
          .doc(heritage.heritageId)
          .update(heritage.toJson());

      return const Right(null);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to update heritage'));
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }
}
