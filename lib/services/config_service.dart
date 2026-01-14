import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:connectivity_plus/connectivity_plus.dart';
import '../models/app_config.dart';

class ConfigService {
  // Default JSON URL - Replace with your actual JSON file URL
  // Set to empty string to skip remote loading
  static const String defaultConfigUrl = 'https://drive.google.com/uc?export=download&id=1uQXoAHmV4jc5UTOTGWQUlMr1Oub4wyaP';
  
  // Fallback JSON URL if first one fails (optional)
  static const String fallbackConfigUrl = '';
  
  /// Get default configuration when network is unavailable or remote load fails
  static AppConfig getDefaultConfig() {
    return AppConfig(
      imageUrls: [
        'https://drive.google.com/uc?export=download&id=17EZ6RDmqxG1mCx9dezzU6VBG3Yo7tQei',
        'https://drive.google.com/uc?export=download&id=11BejkgBZIe0mK190hSJoPCklKetNcSoJ',
        'https://drive.google.com/uc?export=download&id=1xAa5JrJcXeJ5soXG84XbV289hnQt1SoC',
        'https://drive.google.com/uc?export=download&id=1Z9uVTFpDl7Yv9qE6vmG6OXt2xcXAAA4B',
        'https://drive.google.com/uc?export=download&id=1JV9PGb-L3QLmEF4B0wSAkLPFWSA-N6rw',
        'https://drive.google.com/uc?export=download&id=1STs-qycbLCX1cejNkpq5CtCVJcXaGYE7',
        'https://drive.google.com/uc?export=download&id=1SPv_xSJCWx85EyzVCDR1I5E7Tt4f_TU1',
        'https://drive.google.com/uc?export=download&id=1RRPy95I519h2dphbv7wgDqy8qGdofLuU',
      ],
      adMobConfig: AdMobConfig(
        bannerAdUnitId: 'ca-app-pub-3940256099942544/6300978111',
        interstitialAdUnitId: 'ca-app-pub-3940256099942544/1033173712',
        androidAppId: 'ca-app-pub-3940256099942544~3347511713',
        iosAppId: 'ca-app-pub-3940256099942544~1458002511',
      ),
    );
  }

  /// Check if device has network connection
  static Future<bool> hasNetworkConnection() async {
    try {
      final connectivityResult = await Connectivity().checkConnectivity();
      return connectivityResult != ConnectivityResult.none;
    } catch (e) {
      print('Error checking connectivity: $e');
      return false;
    }
  }
  
  /// Load configuration from JSON URL
  static Future<AppConfig?> loadConfig({String? configUrl}) async {
    final url = configUrl ?? defaultConfigUrl;
    
    // If URL is empty, skip remote loading
    if (url.isEmpty) {
      print('No remote config URL configured, using local config');
      return null;
    }
    
    // Check network first
    final hasNetwork = await hasNetworkConnection();
    if (!hasNetwork) {
      print('No network connection available');
      return null;
    }
    
    try {
      final response = await http.get(
        Uri.parse(url),
      ).timeout(
        const Duration(seconds: 10),
        onTimeout: () {
          throw Exception('Timeout loading config');
        },
      );
      
      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        final config = AppConfig.fromJson(jsonData);
        print('Config loaded successfully from remote URL');
        return config;
      } else {
        print('Failed to load config: ${response.statusCode}');
        // Try fallback URL if it's different and not empty
        if (fallbackConfigUrl.isNotEmpty && url != fallbackConfigUrl) {
          return await loadConfig(configUrl: fallbackConfigUrl);
        }
        return null;
      }
    } catch (e) {
      print('Error loading config from $url: $e');
      // Try fallback URL if it's different and not empty
      if (fallbackConfigUrl.isNotEmpty && url != fallbackConfigUrl) {
        try {
          return await loadConfig(configUrl: fallbackConfigUrl);
        } catch (fallbackError) {
          print('Fallback URL also failed: $fallbackError');
        }
      }
      return null;
    }
  }
}

