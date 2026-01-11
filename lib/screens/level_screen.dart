import 'package:flutter/material.dart';
import 'game_screen.dart';
import '../constants/colors.dart';
import '../widgets/banner_ad_widget.dart';
import '../services/admob_service.dart';

enum Difficulty {
  easy,
  medium,
  hard,
}

class LevelScreen extends StatelessWidget {
  const LevelScreen({super.key});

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
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: Image.asset(
                          'assets/logo.png',
                          width: 180,
                          height: 180,
                          fit: BoxFit.contain,
                        ),
                      ),
                      const SizedBox(height: 20),
                      const Text(
                        'Select Difficulty',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: AppColors.mainText,
                        ),
                      ),
                      const SizedBox(height: 50),
                      _DifficultyButton(
                        difficulty: Difficulty.easy,
                        label: 'Easy',
                        gridSize: '4x4',
                        cardCount: '16 cards',
                        onPressed: () {
                          AdMobService.showInterstitialAd();
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const GameScreen(
                                difficulty: Difficulty.easy,
                              ),
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 20),
                      _DifficultyButton(
                        difficulty: Difficulty.medium,
                        label: 'Medium',
                        gridSize: '4x5',
                        cardCount: '20 cards',
                        onPressed: () {
                          AdMobService.showInterstitialAd();
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const GameScreen(
                                difficulty: Difficulty.medium,
                              ),
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 20),
                      _DifficultyButton(
                        difficulty: Difficulty.hard,
                        label: 'Hard',
                        gridSize: '5x6',
                        cardCount: '30 cards',
                        onPressed: () {
                          AdMobService.showInterstitialAd();
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const GameScreen(
                                difficulty: Difficulty.hard,
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const BannerAdWidget(),
          ],
        ),
      ),
    );
  }
}

class _DifficultyButton extends StatefulWidget {
  final Difficulty difficulty;
  final String label;
  final String gridSize;
  final String cardCount;
  final VoidCallback onPressed;

  const _DifficultyButton({
    required this.difficulty,
    required this.label,
    required this.gridSize,
    required this.cardCount,
    required this.onPressed,
  });

  @override
  State<_DifficultyButton> createState() => _DifficultyButtonState();
}

class _DifficultyButtonState extends State<_DifficultyButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 200,
      height: 80,
      child: MouseRegion(
        onEnter: (_) => setState(() => _isHovered = true),
        onExit: (_) => setState(() => _isHovered = false),
        child: ElevatedButton(
          onPressed: widget.onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: _isHovered ? AppColors.primaryHover : AppColors.primary,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            elevation: 5,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                widget.label,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '${widget.gridSize} • ${widget.cardCount}',
                style: const TextStyle(
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

