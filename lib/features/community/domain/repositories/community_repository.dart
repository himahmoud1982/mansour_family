import 'package:fpdart/fpdart.dart';
import 'package:mansour_family/core/error/failures.dart';
import 'package:mansour_family/features/community/data/models/event_model.dart';
import 'package:mansour_family/features/community/data/models/poll_model.dart';
import 'package:mansour_family/features/community/data/models/announcement_model.dart';
import 'package:mansour_family/features/community/data/models/heritage_model.dart';

/// Community Repository Interface
abstract class CommunityRepository {
  // Events
  Future<Either<Failure, List<EventModel>>> getAllEvents();
  Future<Either<Failure, EventModel>> getEventById(String eventId);
  Future<Either<Failure, void>> createEvent(EventModel event);
  Future<Either<Failure, void>> addAttendee(String eventId, String uid);
  
  // Polls
  Future<Either<Failure, List<PollModel>>> getActivePolls();
  Future<Either<Failure, PollModel>> getPollById(String pollId);
  Future<Either<Failure, void>> createPoll(PollModel poll);
  Future<Either<Failure, void>> votePoll({
    required String pollId,
    required String uid,
    required int optionIndex,
  });
  Future<Either<Failure, void>> closePoll(String pollId);
  
  // Announcements
  Future<Either<Failure, List<AnnouncementModel>>> getAllAnnouncements();
  Future<Either<Failure, void>> createAnnouncement(AnnouncementModel announcement);
  Future<Either<Failure, void>> incrementInteraction(String announcementId);
  
  // Heritage
  Future<Either<Failure, List<HeritageModel>>> getAllHeritage();
  Future<Either<Failure, void>> createHeritage(HeritageModel heritage);
  Future<Either<Failure, void>> updateHeritage(HeritageModel heritage);
}
