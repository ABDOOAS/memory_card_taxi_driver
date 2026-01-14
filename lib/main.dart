import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'services/admob_service.dart';
import 'constants/colors.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize AdMob asynchronously (non-blocking)
  // Ad Unit IDs will be loaded from remote JSON config in splash screen
  // Use unawaited to prevent blocking, but don't wait for it
  Future.delayed(const Duration(milliseconds: 100), () {
    AdMobService.initialize().catchError((e) {
      print('Error initializing AdMob: $e');
      // Continue app execution even if AdMob fails
    });
  });
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Crazy Taxi Driver : memory game',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.light(
          primary: AppColors.primary,
          secondary: AppColors.secondary,
          surface: AppColors.cardBackground,
          background: AppColors.mainBackground,
          error: Colors.red,
          onPrimary: Colors.white,
          onSecondary: Colors.white,
          onSurface: AppColors.mainText,
          onBackground: AppColors.mainText,
        ),
        scaffoldBackgroundColor: AppColors.mainBackground,
        textTheme: const TextTheme(
          bodyLarge: TextStyle(color: AppColors.mainText),
          bodyMedium: TextStyle(color: AppColors.mainText),
          bodySmall: TextStyle(color: AppColors.secondaryText),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            elevation: 2,
          ),
        ),
      ),
      home: const SplashScreen(),
    );
  }
}
