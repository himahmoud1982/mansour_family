import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:mansour_family/features/community/data/models/event_model.dart';
import 'package:mansour_family/features/community/data/models/poll_model.dart';
import 'package:mansour_family/features/community/data/models/announcement_model.dart';
import 'package:mansour_family/features/community/data/models/heritage_model.dart';
import 'package:mansour_family/features/community/data/repositories/community_repository_impl.dart';
import 'package:mansour_family/features/community/domain/repositories/community_repository.dart';

part 'community_provider.g.dart';

/// Provider for CommunityRepository instance
@riverpod
CommunityRepository communityRepository(CommunityRepositoryRef ref) {
  return CommunityRepositoryImpl();
}

// ========== Events ==========

/// Provider for all events
@riverpod
Future<List<EventModel>> allEvents(AllEventsRef ref) async {
  final communityRepo = ref.watch(communityRepositoryProvider);
  final result = await communityRepo.getAllEvents();
  
  return result.fold(
    (failure) => [],
    (events) => events,
  );
}

// ========== Polls ==========

/// Provider for active polls
@riverpod
Future<List<PollModel>> activePolls(ActivePollsRef ref) async {
  final communityRepo = ref.watch(communityRepositoryProvider);
  final result = await communityRepo.getActivePolls();
  
  return result.fold(
    (failure) => [],
    (polls) => polls,
  );
}

// ========== Announcements ==========

/// Provider for all announcements
@riverpod
Future<List<AnnouncementModel>> allAnnouncements(AllAnnouncementsRef ref) async {
  final communityRepo = ref.watch(communityRepositoryProvider);
  final result = await communityRepo.getAllAnnouncements();
  
  return result.fold(
    (failure) => [],
    (announcements) => announcements,
  );
}

// ========== Heritage ==========

/// Provider for all heritage
@riverpod
Future<List<HeritageModel>> allHeritage(AllHeritageRef ref) async {
  final communityRepo = ref.watch(communityRepositoryProvider);
  final result = await communityRepo.getAllHeritage();
  
  return result.fold(
    (failure) => [],
    (heritage) => heritage,
  );
}

/// Community state notifier for handling community actions
@riverpod
class CommunityNotifier extends _$CommunityNotifier {
  @override
  FutureOr<void> build() {
    // Initialize - no initial state needed
  }

  // ========== Events ==========

  /// Create new event
  Future<bool> createEvent(EventModel event) async {
    state = const AsyncLoading();
    
    final communityRepo = ref.read(communityRepositoryProvider);
    final result = await communityRepo.createEvent(event);
    
    return result.fold(
      (failure) {
        state = AsyncError(failure, StackTrace.current);
        return false;
      },
      (_) {
        state = const AsyncData(null);
        ref.invalidate(allEventsProvider);
        return true;
      },
    );
  }

  /// Add attendee to event (QR scan)
  Future<bool> addAttendee(String eventId, String uid) async {
    final communityRepo = ref.read(communityRepositoryProvider);
    final result = await communityRepo.addAttendee(eventId, uid);
    
    return result.fold(
      (failure) => false,
      (_) {
        ref.invalidate(allEventsProvider);
        return true;
      },
    );
  }

  // ========== Polls ==========

  /// Create new poll
  Future<bool> createPoll(PollModel poll) async {
    state = const AsyncLoading();
    
    final communityRepo = ref.read(communityRepositoryProvider);
    final result = await communityRepo.createPoll(poll);
    
    return result.fold(
      (failure) {
        state = AsyncError(failure, StackTrace.current);
        return false;
      },
      (_) {
        state = const AsyncData(null);
        ref.invalidate(activePollsProvider);
        return true;
      },
    );
  }

  /// Vote on poll
  Future<bool> votePoll({
    required String pollId,
    required String uid,
    required int optionIndex,
  }) async {
    final communityRepo = ref.read(communityRepositoryProvider);
    final result = await communityRepo.votePoll(
      pollId: pollId,
      uid: uid,
      optionIndex: optionIndex,
    );
    
    return result.fold(
      (failure) => false,
      (_) {
        ref.invalidate(activePollsProvider);
        return true;
      },
    );
  }

  /// Close poll
  Future<bool> closePoll(String pollId) async {
    final communityRepo = ref.read(communityRepositoryProvider);
    final result = await communityRepo.closePoll(pollId);
    
    return result.fold(
      (failure) => false,
      (_) {
        ref.invalidate(activePollsProvider);
        return true;
      },
    );
  }

  // ========== Announcements ==========

  /// Create new announcement
  Future<bool> createAnnouncement(AnnouncementModel announcement) async {
    state = const AsyncLoading();
    
    final communityRepo = ref.read(communityRepositoryProvider);
    final result = await communityRepo.createAnnouncement(announcement);
    
    return result.fold(
      (failure) {
        state = AsyncError(failure, StackTrace.current);
        return false;
      },
      (_) {
        state = const AsyncData(null);
        ref.invalidate(allAnnouncementsProvider);
        return true;
      },
    );
  }

  /// Increment interaction (like)
  Future<bool> incrementInteraction(String announcementId) async {
    final communityRepo = ref.read(communityRepositoryProvider);
    final result = await communityRepo.incrementInteraction(announcementId);
    
    return result.fold(
      (failure) => false,
      (_) {
        ref.invalidate(allAnnouncementsProvider);
        return true;
      },
    );
  }

  // ========== Heritage ==========

  /// Create new heritage
  Future<bool> createHeritage(HeritageModel heritage) async {
    state = const AsyncLoading();
    
    final communityRepo = ref.read(communityRepositoryProvider);
    final result = await communityRepo.createHeritage(heritage);
    
    return result.fold(
      (failure) {
        state = AsyncError(failure, StackTrace.current);
        return false;
      },
      (_) {
        state = const AsyncData(null);
        ref.invalidate(allHeritageProvider);
        return true;
      },
    );
  }

  /// Update heritage
  Future<bool> updateHeritage(HeritageModel heritage) async {
    state = const AsyncLoading();
    
    final communityRepo = ref.read(communityRepositoryProvider);
    final result = await communityRepo.updateHeritage(heritage);
    
    return result.fold(
      (failure) {
        state = AsyncError(failure, StackTrace.current);
        return false;
      },
      (_) {
        state = const AsyncData(null);
        ref.invalidate(allHeritageProvider);
        return true;
      },
    );
  }
}
