import 'package:flutter/material.dart';
import 'main_menu_screen.dart';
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

  @override
  void initState() {
    super.initState();
    _initializeApp();
  }

  Future<void> _initializeApp() async {
    try {
      setState(() {
        _statusMessage = 'Checking network...';
      });

      // Check network connection with timeout
      bool hasNetwork = false;
      try {
        hasNetwork = await ConfigService.hasNetworkConnection()
            .timeout(const Duration(seconds: 5));
      } catch (e) {
        print('Network check timeout or error: $e');
        hasNetwork = false;
      }
      
      if (!hasNetwork) {
        setState(() {
          _statusMessage = 'No network connection. Please check your internet.';
        });
        
        // Wait a bit and show error
        await Future.delayed(const Duration(seconds: 2));
        
        setState(() {
          _statusMessage = 'Using default configuration';
        });
        
        // Use default config when no network
        try {
          final defaultConfig = ConfigService.getDefaultConfig();
          AppConfigProvider.setConfig(defaultConfig);
          await _updateAdMobConfig(defaultConfig.adMobConfig);
        } catch (e) {
          print('Error setting default config: $e');
        }
      } else {
        setState(() {
          _statusMessage = 'Loading configuration...';
        });

        // Load config from remote JSON URL with timeout
        AppConfig? config;
        try {
          config = await ConfigService.loadConfig()
              .timeout(const Duration(seconds: 10));
        } catch (e) {
          print('Config load timeout or error: $e');
          config = null;
        }
        
        if (config != null) {
          // Use config from remote JSON
          try {
            AppConfigProvider.setConfig(config);
            await _updateAdMobConfig(config.adMobConfig);
            setState(() {
              _statusMessage = 'Configuration loaded!';
            });
          } catch (e) {
            print('Error setting config: $e');
            // Fallback to default
            final defaultConfig = ConfigService.getDefaultConfig();
            AppConfigProvider.setConfig(defaultConfig);
            await _updateAdMobConfig(defaultConfig.adMobConfig);
          }
        } else {
          // Fallback to default config if remote load fails
          setState(() {
            _statusMessage = 'Failed to load config. Using defaults...';
          });
          try {
            final defaultConfig = ConfigService.getDefaultConfig();
            AppConfigProvider.setConfig(defaultConfig);
            await _updateAdMobConfig(defaultConfig.adMobConfig);
          } catch (e) {
            print('Error setting default config: $e');
          }
        }
      }

      // Wait a bit to show loaded message
      await Future.delayed(const Duration(milliseconds: 500));

      if (mounted) {
        setState(() {
          _isLoading = false;
          _statusMessage = 'Ready!';
        });

        // Navigate to main menu
        await Future.delayed(const Duration(milliseconds: 800));
        
        if (mounted) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const MainMenuScreen()),
          );
        }
      }
    } catch (e) {
      print('Error in _initializeApp: $e');
      // Ensure we still navigate even if there's an error
      if (mounted) {
        setState(() {
          _isLoading = false;
          _statusMessage = 'Ready!';
        });
        await Future.delayed(const Duration(milliseconds: 1000));
        if (mounted) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const MainMenuScreen()),
          );
        }
      }
    }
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
        child: Column(
          children: [
            Expanded(
              child: Container(
                decoration: const BoxDecoration(
                  color: AppColors.mainBackground,
                ),
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Logo Container with shadow
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(25),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.2),
                                blurRadius: 30,
                                offset: const Offset(0, 15),
                              ),
                            ],
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(25),
                            child: Image.asset(
                              'assets/logo.png',
                              width: 300,
                              height: 300,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                        const SizedBox(height: 25),
                        // Title Container
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                          decoration: BoxDecoration(
                            color: AppColors.cardBackground,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.08),
                                blurRadius: 12,
                                offset: const Offset(0, 6),
                              ),
                            ],
                          ),
                          child: const Column(
                            children: [
                              Text(
                                'Crazy Taxi Driver',
                                style: TextStyle(
                                  fontSize: 32,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.mainText,
                                  letterSpacing: 1.0,
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                'memory game',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.secondaryText,
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 18),
                        Text(
                          'Test Your Memory',
                          style: TextStyle(
                            fontSize: 18,
                            color: AppColors.secondaryText.withOpacity(0.9),
                            fontWeight: FontWeight.w500,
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
                          const SizedBox(height: 12),
                          Text(
                            _statusMessage,
                            style: const TextStyle(
                              fontSize: 16,
                              color: AppColors.secondaryText,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

