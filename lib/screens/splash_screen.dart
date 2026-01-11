import 'package:flutter/material.dart';
import 'level_screen.dart';
import '../constants/colors.dart';
import '../services/config_service.dart';
import '../services/app_config_provider.dart';
import '../services/admob_service.dart';
import '../models/app_config.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  String _statusMessage = 'Initializing...';
  bool _isLoading = true;
  bool _hasError = false;

  @override
  void initState() {
    super.initState();
    _initializeApp();
  }

  Future<void> _initializeApp() async {
    setState(() {
      _statusMessage = 'Checking network...';
      _hasError = false;
    });

    // Check network connection
    final hasNetwork = await ConfigService.hasNetworkConnection();
    
    if (!hasNetwork) {
      setState(() {
        _isLoading = false;
        _hasError = true;
        _statusMessage = 'No network connection. Please check your internet and try again.';
      });
      return;
    }

    setState(() {
      _statusMessage = 'Loading configuration...';
    });

    // Load config from remote JSON URL
    final config = await ConfigService.loadConfig();
    
    if (config != null) {
      // Config loaded successfully
      AppConfigProvider.setConfig(config);
      await _updateAdMobConfig(config.adMobConfig);
      
      setState(() {
        _statusMessage = 'Configuration loaded!';
      });

      // Wait a bit to show loaded message
      await Future.delayed(const Duration(milliseconds: 500));

      // Navigate to level screen only if config loaded
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const LevelScreen()),
        );
      }
    } else {
      // Config failed to load - show error and stay on splash screen
      setState(() {
        _isLoading = false;
        _hasError = true;
        _statusMessage = 'Failed to load configuration. Please check your internet connection and try again.';
      });
    }
  }

  void _retry() {
    setState(() {
      _isLoading = true;
      _hasError = false;
      _statusMessage = 'Retrying...';
    });
    _initializeApp();
  }

  Future<void> _updateAdMobConfig(AdMobConfig adMobConfig) async {
    try {
      // Update AdMob service with IDs from config
      // Note: This requires updating AdMobService to accept dynamic IDs
      await AdMobService.updateConfig(adMobConfig);
    } catch (e) {
      print('Error updating AdMob config: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.mainBackground,
      body: SafeArea(
        child: Container(
          decoration: const BoxDecoration(
            color: AppColors.mainBackground,
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Image.asset(
                    'assets/logo.png',
                    width: 200,
                    height: 200,
                    fit: BoxFit.contain,
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  'Crazy Taxi Driver',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: AppColors.mainText,
                  ),
                ),
                const SizedBox(height: 5),
                const Text(
                  'memory game',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                    color: AppColors.secondaryText,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Test Your Memory',
                  style: TextStyle(
                    fontSize: 18,
                    color: AppColors.secondaryText,
                  ),
                ),
                const SizedBox(height: 30),
                if (_isLoading) ...[
                  const SizedBox(
                    width: 30,
                    height: 30,
                    child: CircularProgressIndicator(
                      strokeWidth: 3,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        AppColors.secondary,
                      ),
                    ),
                  ),
                  const SizedBox(height: 15),
                  Text(
                    _statusMessage,
                    style: const TextStyle(
                      fontSize: 14,
                      color: AppColors.secondaryText,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
                if (_hasError) ...[
                  Icon(
                    Icons.error_outline,
                    color: Colors.red,
                    size: 48,
                  ),
                  const SizedBox(height: 20),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40),
                    child: Text(
                      _statusMessage,
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.red,
                        fontWeight: FontWeight.w500,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: 30),
                  ElevatedButton(
                    onPressed: _retry,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 30,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      'Retry',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

