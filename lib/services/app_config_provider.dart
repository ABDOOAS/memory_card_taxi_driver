import '../models/app_config.dart';

class AppConfigProvider {
  static AppConfig? _config;

  static void setConfig(AppConfig config) {
    _config = config;
  }

  static AppConfig? get config => _config;

  static List<String> getImageUrls() {
    if (_config != null && _config!.imageUrls.isNotEmpty) {
      return _config!.imageUrls;
    }
    // Return default image URLs if config not loaded
    return [
      'https://drive.google.com/uc?export=download&id=17EZ6RDmqxG1mCx9dezzU6VBG3Yo7tQei',
      'https://drive.google.com/uc?export=download&id=11BejkgBZIe0mK190hSJoPCklKetNcSoJ',
      'https://drive.google.com/uc?export=download&id=1xAa5JrJcXeJ5soXG84XbV289hnQt1SoC',
      'https://drive.google.com/uc?export=download&id=1Z9uVTFpDl7Yv9qE6vmG6OXt2xcXAAA4B',
      'https://drive.google.com/uc?export=download&id=1JV9PGb-L3QLmEF4B0wSAkLPFWSA-N6rw',
      'https://drive.google.com/uc?export=download&id=1STs-qycbLCX1cejNkpq5CtCVJcXaGYE7',
      'https://drive.google.com/uc?export=download&id=1SPv_xSJCWx85EyzVCDR1I5E7Tt4f_TU1',
      'https://drive.google.com/uc?export=download&id=1RRPy95I519h2dphbv7wgDqy8qGdofLuU',
    ];
  }

  static AdMobConfig getAdMobConfig() {
    if (_config != null) {
      return _config!.adMobConfig;
    }
    // Return default AdMob config if not loaded
    return AdMobConfig(
      bannerAdUnitId: 'ca-app-pub-3940256099942544/6300978111',
      interstitialAdUnitId: 'ca-app-pub-3940256099942544/1033173712',
      androidAppId: 'ca-app-pub-3940256099942544~3347511713',
      iosAppId: 'ca-app-pub-3940256099942544~1458002511',
    );
  }
}


