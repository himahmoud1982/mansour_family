// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'community_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$communityRepositoryHash() =>
    r'344dd7877cd46fc74bd1cf53528c61dfa3248bb5';

/// Provider for CommunityRepository instance
///
/// Copied from [communityRepository].
@ProviderFor(communityRepository)
final communityRepositoryProvider =
    AutoDisposeProvider<CommunityRepository>.internal(
  communityRepository,
  name: r'communityRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$communityRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef CommunityRepositoryRef = AutoDisposeProviderRef<CommunityRepository>;
String _$allEventsHash() => r'c8802d7ac50b527296af4a2015ca7da3a918917f';

/// Provider for all events
///
/// Copied from [allEvents].
@ProviderFor(allEvents)
final allEventsProvider = AutoDisposeFutureProvider<List<EventModel>>.internal(
  allEvents,
  name: r'allEventsProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$allEventsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef AllEventsRef = AutoDisposeFutureProviderRef<List<EventModel>>;
String _$activePollsHash() => r'4da35b5ea0b6c746556d7a5de9d4a07adf99842b';

/// Provider for active polls
///
/// Copied from [activePolls].
@ProviderFor(activePolls)
final activePollsProvider = AutoDisposeFutureProvider<List<PollModel>>.internal(
  activePolls,
  name: r'activePollsProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$activePollsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef ActivePollsRef = AutoDisposeFutureProviderRef<List<PollModel>>;
String _$allAnnouncementsHash() => r'88ef5d44c54b1e486b3d5505a8b8a5780d340b29';

/// Provider for all announcements
///
/// Copied from [allAnnouncements].
@ProviderFor(allAnnouncements)
final allAnnouncementsProvider =
    AutoDisposeFutureProvider<List<AnnouncementModel>>.internal(
  allAnnouncements,
  name: r'allAnnouncementsProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$allAnnouncementsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef AllAnnouncementsRef
    = AutoDisposeFutureProviderRef<List<AnnouncementModel>>;
String _$allHeritageHash() => r'15d02558f7da2e745713deba9d4e3cbf5f3e377a';

/// Provider for all heritage
///
/// Copied from [allHeritage].
@ProviderFor(allHeritage)
final allHeritageProvider =
    AutoDisposeFutureProvider<List<HeritageModel>>.internal(
  allHeritage,
  name: r'allHeritageProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$allHeritageHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef AllHeritageRef = AutoDisposeFutureProviderRef<List<HeritageModel>>;
String _$communityNotifierHash() => r'29038ea30a7abc11a0339983809b59d2578f03d4';

/// Community state notifier for handling community actions
///
/// Copied from [CommunityNotifier].
@ProviderFor(CommunityNotifier)
final communityNotifierProvider =
    AutoDisposeAsyncNotifierProvider<CommunityNotifier, void>.internal(
  CommunityNotifier.new,
  name: r'communityNotifierProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$communityNotifierHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$CommunityNotifier = AutoDisposeAsyncNotifier<void>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
