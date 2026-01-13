class AppConfig {
  final List<String> imageUrls;
  final AdMobConfig adMobConfig;

  AppConfig({
    required this.imageUrls,
    required this.adMobConfig,
  });

  factory AppConfig.fromJson(Map<String, dynamic> json) {
    return AppConfig(
      imageUrls: List<String>.from(json['imageUrls'] ?? []),
      adMobConfig: AdMobConfig.fromJson(json['adMobConfig'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'imageUrls': imageUrls,
      'adMobConfig': adMobConfig.toJson(),
    };
  }
}

class AdMobConfig {
  final String bannerAdUnitId;
  final String interstitialAdUnitId;
  final String androidAppId;
  final String iosAppId;

  AdMobConfig({
    required this.bannerAdUnitId,
    required this.interstitialAdUnitId,
    required this.androidAppId,
    required this.iosAppId,
  });

  factory AdMobConfig.fromJson(Map<String, dynamic> json) {
    return AdMobConfig(
      bannerAdUnitId: json['bannerAdUnitId'] ?? '',
      interstitialAdUnitId: json['interstitialAdUnitId'] ?? '',
      androidAppId: json['androidAppId'] ?? '',
      iosAppId: json['iosAppId'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'bannerAdUnitId': bannerAdUnitId,
      'interstitialAdUnitId': interstitialAdUnitId,
      'androidAppId': androidAppId,
      'iosAppId': iosAppId,
    };
  }
}


