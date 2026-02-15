/// Interface for AdMob Ad Manager Service
/// Handles all AdMob-related operations including app open ads,
/// native ads, interstitial ads, and rewarded video ads
abstract class IAdManagerService {
  /// Initialize AdMob with test or production ad units
  Future<void> initialize({bool isTestMode = true});

  /// Load and show App Open Ad
  /// Shows on cold start and after 4-hour intervals
  Future<void> showAppOpenAd();

  /// Load a Native Ad for display
  /// Returns a widget that can be injected into lists
  Future<void> loadNativeAd(String adUnitId);

  /// Show Interstitial Ad
  /// Triggered after positive actions with frequency capping
  Future<void> showInterstitialAd();

  /// Show Rewarded Video Ad
  /// User watches full video to support the app
  Future<void> showRewardedAd();

  /// Check if an ad is ready to show
  bool isAdReady(String adType);

  /// Dispose of all loaded ads
  void dispose();
}
