import 'package:google_mobile_ads/google_mobile_ads.dart';

class AdService {
  /// TEST IDs (use until PlayStore publish)
  static String bannerAdUnitId = 'ca-app-pub-9896940891842220/9234318806';

  static String interstitialAdUnitId = 'ca-app-pub-9896940891842220/2147307914';

  static InterstitialAd? _interstitialAd;

  static DateTime? _lastAdTime;

  /// LOAD INTERSTITIAL
  static void loadInterstitial() {
    InterstitialAd.load(
      adUnitId: interstitialAdUnitId,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          _interstitialAd = ad;
        },
        onAdFailedToLoad: (error) {
          _interstitialAd = null;
        },
      ),
    );
  }

  /// SHOW INTERSTITIAL WITH GAP
  static void showInterstitial() {
    if (_interstitialAd == null) return;

    if (_lastAdTime != null) {
      final diff = DateTime.now().difference(_lastAdTime!);
      if (diff.inSeconds < 60) return; // 60 sec gap
    }

    _interstitialAd!.show();

    _lastAdTime = DateTime.now();

    _interstitialAd = null;

    loadInterstitial();
  }
}
