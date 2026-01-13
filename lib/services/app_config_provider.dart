import '../models/app_config.dart';

/// Global app configuration provider
/// Stores configuration loaded from JSON
class AppConfigProvider {
  static AppConfig? _config;
  
  static AppConfig? get config => _config;
  
  static void setConfig(AppConfig config) {
    _config = config;
  }
  
  static List<String> getImageUrls() {
    return _config?.imageUrls ?? [];
  }
  
  static AdMobConfig? getAdMobConfig() {
    return _config?.adMobConfig;
  }
  
  static void clear() {
    _config = null;
  }
}


