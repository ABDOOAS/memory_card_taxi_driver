import 'package:google_mobile_ads/google_mobile_ads.dart';
import '../models/app_config.dart';

/// AdMob Service for managing Google Mobile Ads
/// 
/// Ad Unit IDs are loaded from remote JSON configuration.
/// No local hardcoded IDs - all IDs come from the remote config.
class AdMobService {
  static String? _bannerAdUnitId;
  static String? _interstitialAdUnitId;

  static Future<void> initialize() async {
    try {
      await MobileAds.instance.initialize();
      print('AdMob initialized - waiting for config from remote JSON');
    } catch (e) {
      print('AdMob initialization failed: $e');
      // Continue even if AdMob fails to initialize
    }
  }

  static String? get bannerAdUnitId {
    return _bannerAdUnitId;
  }
  
  static String? get interstitialAdUnitId {
    return _interstitialAdUnitId;
  }
  
  static bool get isBannerAdReady => _bannerAdUnitId != null && _bannerAdUnitId!.isNotEmpty;
  static bool get isInterstitialAdReady => _interstitialAdUnitId != null && _interstitialAdUnitId!.isNotEmpty;

  /// Update AdMob configuration from JSON config (loaded from remote host)
  static Future<void> updateConfig(AdMobConfig config) async {
    try {
      // Update Ad Unit IDs from remote JSON config
      if (config.bannerAdUnitId.isNotEmpty) {
        _bannerAdUnitId = config.bannerAdUnitId;
        print('Banner Ad Unit ID updated from remote config: ${config.bannerAdUnitId}');
      } else {
        print('Warning: Banner Ad Unit ID is empty in config');
      }
      
      if (config.interstitialAdUnitId.isNotEmpty) {
        _interstitialAdUnitId = config.interstitialAdUnitId;
        // Reload interstitial ad with new ID from remote config
        disposeInterstitialAd();
        loadInterstitialAd();
        print('Interstitial Ad Unit ID updated from remote config: ${config.interstitialAdUnitId}');
      } else {
        print('Warning: Interstitial Ad Unit ID is empty in config');
      }
      
      print('AdMob config updated from remote JSON');
    } catch (e) {
      print('Error updating AdMob config: $e');
    }
  }

  // Interstitial Ad Management
  static InterstitialAd? _interstitialAd;
  static bool _isInterstitialAdReady = false;

  static void loadInterstitialAd() {
    try {
      final adUnitId = _interstitialAdUnitId;
      if (adUnitId == null || adUnitId.isEmpty) {
        print('Interstitial Ad Unit ID not loaded from config yet');
        return;
      }
      
      InterstitialAd.load(
        adUnitId: adUnitId,
        request: const AdRequest(),
        adLoadCallback: InterstitialAdLoadCallback(
          onAdLoaded: (InterstitialAd ad) {
            _interstitialAd = ad;
            _isInterstitialAdReady = true;
            _interstitialAd!.fullScreenContentCallback = FullScreenContentCallback(
              onAdDismissedFullScreenContent: (InterstitialAd ad) {
                ad.dispose();
                _interstitialAd = null;
                _isInterstitialAdReady = false;
                // Load next interstitial ad
                Future.delayed(const Duration(seconds: 1), () {
                  loadInterstitialAd();
                });
              },
              onAdFailedToShowFullScreenContent: (InterstitialAd ad, AdError error) {
                ad.dispose();
                _interstitialAd = null;
                _isInterstitialAdReady = false;
                Future.delayed(const Duration(seconds: 1), () {
                  loadInterstitialAd();
                });
              },
            );
          },
          onAdFailedToLoad: (LoadAdError error) {
            _interstitialAd = null;
            _isInterstitialAdReady = false;
            print('Interstitial ad failed to load: $error');
          },
        ),
      );
    } catch (e) {
      print('Error loading interstitial ad: $e');
      _interstitialAd = null;
      _isInterstitialAdReady = false;
    }
  }

  static void showInterstitialAd() {
    try {
      // Check if ad unit ID is loaded from remote config
      if (_interstitialAdUnitId == null || _interstitialAdUnitId!.isEmpty) {
        print('Interstitial Ad Unit ID not loaded from config yet');
        return;
      }
      
      if (_isInterstitialAdReady && _interstitialAd != null) {
        _interstitialAd!.show();
      } else {
        // If ad is not ready, try to load one
        loadInterstitialAd();
      }
    } catch (e) {
      print('Error showing interstitial ad: $e');
      // Try to load a new ad if showing fails
      loadInterstitialAd();
    }
  }

  static void disposeInterstitialAd() {
    _interstitialAd?.dispose();
    _interstitialAd = null;
    _isInterstitialAdReady = false;
  }
}

