import 'package:flutter/material.dart';
import 'game_screen.dart';
import '../constants/colors.dart';
import '../widgets/banner_ad_widget.dart';
import '../services/admob_service.dart';

enum Difficulty {
  veryEasy,
  easy,
  medium,
  hard,
  expert,
  master,
  extreme,
}

class LevelScreen extends StatelessWidget {
  const LevelScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final buttonWidth = screenWidth > 400 ? 320.0 : screenWidth * 0.8;
    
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
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // Logo Container with shadow
                        Center(
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(25),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  blurRadius: 20,
                                  offset: const Offset(0, 10),
                                ),
                              ],
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(25),
                              child: Image.asset(
                                'assets/logo.png',
                                width: 200,
                                height: 200,
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 25),
                        // Title with better styling
                        Center(
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                            decoration: BoxDecoration(
                              color: AppColors.cardBackground,
                              borderRadius: BorderRadius.circular(20),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.05),
                                  blurRadius: 10,
                                  offset: const Offset(0, 5),
                                ),
                              ],
                            ),
                            child: const Text(
                              'Select Difficulty',
                              style: TextStyle(
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                                color: AppColors.mainText,
                                letterSpacing: 1.2,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 35),
                        // Difficulty buttons with better spacing
                        Center(
                          child: _DifficultyButton(
                          difficulty: Difficulty.veryEasy,
                          label: 'Very Easy',
                          gridSize: '3x4',
                          cardCount: '12 cards',
                          stars: 1,
                          width: buttonWidth,
                          onPressed: () {
                            AdMobService.showInterstitialAd();
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const GameScreen(
                                  difficulty: Difficulty.veryEasy,
                                ),
                              ),
                            );
                          },
                          ),
                        ),
                        const SizedBox(height: 12),
                        Center(
                          child: _DifficultyButton(
                            difficulty: Difficulty.easy,
                          label: 'Easy',
                          gridSize: '4x4',
                          cardCount: '16 cards',
                          stars: 2,
                          width: buttonWidth,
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
                        ),
                        const SizedBox(height: 12),
                        Center(
                          child: _DifficultyButton(
                            difficulty: Difficulty.medium,
                          label: 'Medium',
                          gridSize: '4x5',
                          cardCount: '20 cards',
                          stars: 3,
                          width: buttonWidth,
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
                        ),
                        const SizedBox(height: 12),
                        Center(
                          child: _DifficultyButton(
                            difficulty: Difficulty.hard,
                          label: 'Hard',
                          gridSize: '5x6',
                          cardCount: '30 cards',
                          stars: 4,
                          width: buttonWidth,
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
                        ),
                        const SizedBox(height: 12),
                        Center(
                          child: _DifficultyButton(
                            difficulty: Difficulty.expert,
                          label: 'Expert',
                          gridSize: '6x6',
                          cardCount: '36 cards',
                          stars: 5,
                          width: buttonWidth,
                          onPressed: () {
                            AdMobService.showInterstitialAd();
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const GameScreen(
                                  difficulty: Difficulty.expert,
                                ),
                              ),
                            );
                          },
                          ),
                        ),
                        const SizedBox(height: 12),
                        Center(
                          child: _DifficultyButton(
                            difficulty: Difficulty.master,
                          label: 'Master',
                          gridSize: '6x7',
                          cardCount: '42 cards',
                          stars: 6,
                          width: buttonWidth,
                          onPressed: () {
                            AdMobService.showInterstitialAd();
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const GameScreen(
                                  difficulty: Difficulty.master,
                                ),
                              ),
                            );
                          },
                          ),
                        ),
                        const SizedBox(height: 12),
                        Center(
                          child: _DifficultyButton(
                            difficulty: Difficulty.extreme,
                          label: 'Extreme',
                          gridSize: '7x8',
                          cardCount: '56 cards',
                          stars: 7,
                          width: buttonWidth,
                          onPressed: () {
                            AdMobService.showInterstitialAd();
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const GameScreen(
                                  difficulty: Difficulty.extreme,
                                ),
                              ),
                            );
                          },
                          ),
                        ),
                        const SizedBox(height: 20),
                      ],
                    ),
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
  final int stars;
  final double width;
  final VoidCallback onPressed;

  const _DifficultyButton({
    required this.difficulty,
    required this.label,
    required this.gridSize,
    required this.cardCount,
    required this.stars,
    required this.width,
    required this.onPressed,
  });

  @override
  State<_DifficultyButton> createState() => _DifficultyButtonState();
}

class _DifficultyButtonState extends State<_DifficultyButton> {
  bool _isHovered = false;
  bool _isPressed = false;

  Color _getDifficultyColor() {
    switch (widget.difficulty) {
      case Difficulty.veryEasy:
        return const Color(0xFF4CAF50); // Green
      case Difficulty.easy:
        return const Color(0xFF8BC34A); // Light Green
      case Difficulty.medium:
        return AppColors.primary; // Yellow
      case Difficulty.hard:
        return const Color(0xFFFF9800); // Orange
      case Difficulty.expert:
        return const Color(0xFFFF5722); // Deep Orange
      case Difficulty.master:
        return const Color(0xFFE91E63); // Pink
      case Difficulty.extreme:
        return const Color(0xFF9C27B0); // Purple
    }
  }

  Color _getDifficultyHoverColor() {
    switch (widget.difficulty) {
      case Difficulty.veryEasy:
        return const Color(0xFF45A049);
      case Difficulty.easy:
        return const Color(0xFF7CB342);
      case Difficulty.medium:
        return AppColors.primaryHover;
      case Difficulty.hard:
        return const Color(0xFFF57C00);
      case Difficulty.expert:
        return const Color(0xFFE64A19);
      case Difficulty.master:
        return const Color(0xFFC2185B);
      case Difficulty.extreme:
        return const Color(0xFF7B1FA2);
    }
  }

  @override
  Widget build(BuildContext context) {
    final baseColor = _getDifficultyColor();
    final hoverColor = _getDifficultyHoverColor();
    
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTapDown: (_) => setState(() => _isPressed = true),
        onTapUp: (_) {
          setState(() => _isPressed = false);
          widget.onPressed();
        },
        onTapCancel: () => setState(() => _isPressed = false),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: widget.width,
          height: 90,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: _isHovered || _isPressed
                  ? [hoverColor, baseColor]
                  : [baseColor, hoverColor],
            ),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: baseColor.withOpacity(_isHovered ? 0.4 : 0.3),
                blurRadius: _isHovered ? 15 : 10,
                offset: Offset(0, _isHovered ? 8 : 5),
              ),
            ],
          ),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: Colors.white.withOpacity(0.2),
                width: 1,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              widget.label,
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                letterSpacing: 0.5,
                              ),
                            ),
                            const SizedBox(width: 8),
                            // Stars indicator
                            Row(
                              children: List.generate(
                                widget.stars,
                                (index) => const Icon(
                                  Icons.star,
                                  size: 16,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Row(
                          children: [
                            Icon(
                              Icons.grid_view,
                              size: 16,
                              color: Colors.white.withOpacity(0.9),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              widget.gridSize,
                              style: TextStyle(
                                fontSize: 15,
                                color: Colors.white.withOpacity(0.9),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Icon(
                              Icons.style,
                              size: 16,
                              color: Colors.white.withOpacity(0.9),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              widget.cardCount,
                              style: TextStyle(
                                fontSize: 15,
                                color: Colors.white.withOpacity(0.9),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.arrow_forward_ios,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

