import 'dart:math';
import 'package:flutter/material.dart';
import '../models/card_model.dart';
import '../widgets/card_widget.dart';
import '../widgets/banner_ad_widget.dart';
import '../constants/colors.dart';
import '../services/admob_service.dart';
import '../services/app_config_provider.dart';
import 'level_screen.dart';

class GameScreen extends StatefulWidget {
  final Difficulty difficulty;

  const GameScreen({
    super.key,
    required this.difficulty,
  });

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  List<CardModel> cards = [];
  List<int> flippedCards = [];
  int moves = 0;
  int wrongAnswers = 0;
  int maxWrongAnswers = 8;
  bool isChecking = false;
  bool isPreviewMode = true;
  bool gameCompleted = false;
  bool gameOver = false;

  // Get image URLs from config (loaded from JSON or fallback to default)
  List<String> get imageUrls {
    final configImages = AppConfigProvider.getImageUrls();
    if (configImages.isNotEmpty) {
      return configImages;
    }
    // Fallback to default images if config not loaded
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

  @override
  void initState() {
    super.initState();
    _setMaxWrongAnswers();
    _initializeGame();
    _startPreviewMode();
  }

  void _setMaxWrongAnswers() {
    switch (widget.difficulty) {
      case Difficulty.veryEasy:
        maxWrongAnswers = 10; // Very Easy: 10 wrong answers allowed
        break;
      case Difficulty.easy:
        maxWrongAnswers = 8; // Easy: 8 wrong answers allowed
        break;
      case Difficulty.medium:
        maxWrongAnswers = 6; // Medium: 6 wrong answers allowed
        break;
      case Difficulty.hard:
        maxWrongAnswers = 5; // Hard: 5 wrong answers allowed
        break;
      case Difficulty.expert:
        maxWrongAnswers = 4; // Expert: 4 wrong answers allowed
        break;
      case Difficulty.master:
        maxWrongAnswers = 3; // Master: 3 wrong answers allowed
        break;
      case Difficulty.extreme:
        maxWrongAnswers = 2; // Extreme: 2 wrong answers allowed
        break;
    }
  }

  void _initializeGame() {
    int cardCount = _getCardCount();
    int neededImages = cardCount ~/ 2;
    
    // Check if we have images
    if (imageUrls.isEmpty) {
      debugPrint('Error: No image URLs provided. Please add image URLs to imageUrls list in game_screen.dart');
      cards = [];
      return;
    }
    
    // Use available images (repeat if necessary)
    List<String> selectedImages = imageUrls.take(neededImages).toList();
    
    // If not enough unique images, cycle through available ones
    while (selectedImages.length < neededImages) {
      int remaining = neededImages - selectedImages.length;
      for (int i = 0; i < remaining && selectedImages.length < neededImages; i++) {
        selectedImages.add(imageUrls[i % imageUrls.length]);
      }
    }
    
    List<String> cardImages = [...selectedImages, ...selectedImages];
    cardImages.shuffle(Random());

    cards = List.generate(
      cardCount,
      (index) => CardModel(
        id: index.toString(),
        imagePath: cardImages[index],
        isFlipped: false,
        isMatched: false,
      ),
    );
  }

  int _getCardCount() {
    switch (widget.difficulty) {
      case Difficulty.veryEasy:
        return 12; // 3x4
      case Difficulty.easy:
        return 16; // 4x4
      case Difficulty.medium:
        return 20; // 4x5
      case Difficulty.hard:
        return 30; // 5x6
      case Difficulty.expert:
        return 36; // 6x6
      case Difficulty.master:
        return 42; // 6x7
      case Difficulty.extreme:
        return 56; // 7x8
    }
  }

  int _getCrossAxisCount() {
    switch (widget.difficulty) {
      case Difficulty.veryEasy:
        return 3;
      case Difficulty.easy:
        return 4;
      case Difficulty.medium:
        return 4;
      case Difficulty.hard:
        return 5;
      case Difficulty.expert:
        return 6;
      case Difficulty.master:
        return 6;
      case Difficulty.extreme:
        return 7;
    }
  }

  void _startPreviewMode() {
    // Show all cards face-up for 5 seconds
    setState(() {
      isPreviewMode = true;
      for (var card in cards) {
        card.isFlipped = true;
      }
    });

    Future.delayed(const Duration(seconds: 5), () {
      if (mounted) {
        setState(() {
          isPreviewMode = false;
          for (var card in cards) {
            card.isFlipped = false;
          }
        });
      }
    });
  }

  void _onCardTap(int index) {
    if (isChecking ||
        isPreviewMode ||
        gameOver ||
        gameCompleted ||
        cards[index].isFlipped ||
        cards[index].isMatched ||
        flippedCards.length >= 2) {
      return;
    }

    setState(() {
      cards[index].isFlipped = true;
      flippedCards.add(index);
    });

    if (flippedCards.length == 2) {
      _checkMatch();
    }
  }

  void _checkMatch() {
    setState(() {
      isChecking = true;
      moves++;
    });

    int firstIndex = flippedCards[0];
    int secondIndex = flippedCards[1];

    if (cards[firstIndex].imagePath == cards[secondIndex].imagePath) {
      // Match found
      Future.delayed(const Duration(milliseconds: 500), () {
        if (mounted) {
          setState(() {
            cards[firstIndex].isMatched = true;
            cards[secondIndex].isMatched = true;
            flippedCards.clear();
            isChecking = false;
          });
          _checkGameComplete();
        }
      });
    } else {
      // No match - increment wrong answers
      wrongAnswers++;
      // Show interstitial ad when wrong answer
      AdMobService.showInterstitialAd();
      Future.delayed(const Duration(milliseconds: 1000), () {
        if (mounted) {
          setState(() {
            cards[firstIndex].isFlipped = false;
            cards[secondIndex].isFlipped = false;
            flippedCards.clear();
            isChecking = false;
          });
          // Check if game over due to too many wrong answers
          if (wrongAnswers >= maxWrongAnswers && !gameOver && !gameCompleted) {
            _showGameOverDialog();
          }
        }
      });
    }
  }

  void _checkGameComplete() {
    bool allMatched = cards.every((card) => card.isMatched);
    if (allMatched && !gameCompleted && !gameOver) {
      gameCompleted = true;
      Future.delayed(const Duration(milliseconds: 500), () {
        if (mounted) {
          _showGameCompleteDialog();
        }
      });
    }
  }

  void _showGameOverDialog() {
    if (gameOver || gameCompleted) return;
    gameOver = true;
    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted) {
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (BuildContext context) {
            return AlertDialog(
              backgroundColor: AppColors.cardBackground,
              title: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Game Over ',
                    style: TextStyle(
                      color: AppColors.mainText,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Text('😔', style: TextStyle(fontSize: 28)),
                ],
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'You\'ve reached the maximum wrong answers!',
                    style: TextStyle(
                      fontSize: 16,
                      color: AppColors.mainText,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Wrong Answers: $wrongAnswers / $maxWrongAnswers',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Total Moves: $moves',
                    style: TextStyle(
                      fontSize: 18,
                      color: AppColors.secondaryText,
                    ),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                    AdMobService.showInterstitialAd();
                    Navigator.of(context).pop();
                  },
                  child: Text(
                    'Back to Menu',
                    style: TextStyle(color: AppColors.secondaryText),
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                    _resetGame();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('Try Again'),
                ),
              ],
            );
          },
        );
      }
    });
  }

  void _showGameCompleteDialog() {
    if (gameOver) return;
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: AppColors.cardBackground,
          title: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Congratulations ',
                style: TextStyle(
                  color: AppColors.mainText,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Text('🎉', style: TextStyle(fontSize: 28)),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'You completed the game!',
                style: TextStyle(
                  fontSize: 18,
                  color: AppColors.mainText,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'Total Moves: $moves',
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Wrong Answers: $wrongAnswers / $maxWrongAnswers',
                style: TextStyle(
                  fontSize: 18,
                  color: AppColors.secondaryText,
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                AdMobService.showInterstitialAd();
                Navigator.of(context).pop();
              },
              child: Text(
                'Back to Menu',
                style: TextStyle(color: AppColors.secondaryText),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                _resetGame();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
              ),
              child: const Text('Play Again'),
            ),
          ],
        );
      },
    );
  }

  void _resetGame() {
    setState(() {
      moves = 0;
      wrongAnswers = 0;
      flippedCards.clear();
      isChecking = false;
      gameCompleted = false;
      gameOver = false;
      isPreviewMode = false;
    });
    _setMaxWrongAnswers();
    _initializeGame();
    _startPreviewMode();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.mainBackground,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        title: const Text(
          'Crazy Taxi Driver : memory game',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        elevation: 2,
        actions: [
          IconButton(
            icon: const Icon(
              Icons.refresh,
              color: Colors.white,
            ),
            tooltip: 'Reset Game',
            onPressed: _resetGame,
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          color: AppColors.mainBackground,
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: _buildInfoCard(
                      icon: Icons.swap_horiz,
                      label: 'Moves',
                      value: moves.toString(),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _buildInfoCard(
                      icon: Icons.error_outline,
                      label: 'Wrong',
                      value: '$wrongAnswers/$maxWrongAnswers',
                      warning: wrongAnswers >= maxWrongAnswers * 0.7,
                    ),
                  ),
                  if (isPreviewMode) ...[
                    const SizedBox(width: 8),
                    Expanded(
                      child: _buildInfoCard(
                        icon: Icons.visibility,
                        label: 'Preview',
                        value: '5s',
                      ),
                    ),
                  ],
                ],
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: _getCrossAxisCount(),
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                    childAspectRatio: 0.85,
                  ),
                  itemCount: cards.length,
                  itemBuilder: (context, index) {
                    return CardWidget(
                      card: cards[index],
                      onTap: () => _onCardTap(index),
                    );
                  },
                ),
              ),
            ),
            const BannerAdWidget(),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard({
    required IconData icon,
    required String label,
    required String value,
    bool warning = false,
  }) {
    Color valueColor = warning && wrongAnswers >= maxWrongAnswers * 0.7
        ? Colors.red
        : AppColors.mainText;
    Color iconColor = warning && wrongAnswers >= maxWrongAnswers * 0.7
        ? Colors.red
        : AppColors.secondary;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: iconColor, size: 18),
          const SizedBox(width: 6),
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 10,
                    color: AppColors.secondaryText,
                  ),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: warning ? 14 : 18,
                    fontWeight: FontWeight.bold,
                    color: valueColor,
                  ),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

