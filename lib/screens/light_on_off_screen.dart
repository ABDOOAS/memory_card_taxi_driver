import 'dart:math';
import 'package:flutter/material.dart';
import '../constants/colors.dart';
import '../widgets/banner_ad_widget.dart';
import '../services/admob_service.dart';

class LightOnOffScreen extends StatefulWidget {
  const LightOnOffScreen({super.key});

  @override
  State<LightOnOffScreen> createState() => _LightOnOffScreenState();
}

class _LightOnOffScreenState extends State<LightOnOffScreen> {
  static const int gridSize = 5;
  List<List<bool>> lights = [];
  int moves = 0;
  bool gameWon = false;

  @override
  void initState() {
    super.initState();
    _initializeGame();
  }

  void _initializeGame() {
    // Create a random solvable puzzle
    lights = List.generate(
      gridSize,
      (i) => List.generate(gridSize, (j) => false),
    );

    // Randomly toggle some lights to create a puzzle
    final random = Random();
    for (int i = 0; i < gridSize; i++) {
      for (int j = 0; j < gridSize; j++) {
        if (random.nextBool()) {
          _toggleLight(i, j, false);
        }
      }
    }

    // Reset moves
    moves = 0;
    gameWon = false;
  }

  void _toggleLight(int row, int col, bool countMove) {
    setState(() {
      // Toggle the clicked light
      lights[row][col] = !lights[row][col];

      // Toggle adjacent lights
      if (row > 0) lights[row - 1][col] = !lights[row - 1][col]; // Top
      if (row < gridSize - 1) lights[row + 1][col] = !lights[row + 1][col]; // Bottom
      if (col > 0) lights[row][col - 1] = !lights[row][col - 1]; // Left
      if (col < gridSize - 1) lights[row][col + 1] = !lights[row][col + 1]; // Right

      if (countMove) {
        moves++;
      }

      // Check if all lights are on
      bool allOn = true;
      for (int i = 0; i < gridSize; i++) {
        for (int j = 0; j < gridSize; j++) {
          if (!lights[i][j]) {
            allOn = false;
            break;
          }
        }
        if (!allOn) break;
      }

      if (allOn && !gameWon) {
        gameWon = true;
        Future.delayed(const Duration(milliseconds: 300), () {
          _showWinDialog();
        });
      }
    });
  }

  void _showWinDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: AppColors.cardBackground,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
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
                'You turned all lights on!',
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
    _initializeGame();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.mainBackground,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        title: const Text(
          'Light On / Off',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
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
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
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
                      children: [
                        Icon(
                          Icons.swap_horiz,
                          color: AppColors.secondary,
                          size: 20,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Moves: $moves',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppColors.mainText,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: AspectRatio(
                    aspectRatio: 1,
                    child: GridView.builder(
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: gridSize,
                        crossAxisSpacing: 8,
                        mainAxisSpacing: 8,
                      ),
                      itemCount: gridSize * gridSize,
                      itemBuilder: (context, index) {
                        int row = index ~/ gridSize;
                        int col = index % gridSize;
                        bool isOn = lights[row][col];

                        return GestureDetector(
                          onTap: () => _toggleLight(row, col, true),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            decoration: BoxDecoration(
                              color: isOn
                                  ? AppColors.primary
                                  : AppColors.cardBackground,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: isOn
                                    ? AppColors.primaryHover
                                    : AppColors.secondaryText.withOpacity(0.3),
                                width: 2,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: isOn
                                      ? AppColors.primary.withOpacity(0.5)
                                      : Colors.black.withOpacity(0.1),
                                  blurRadius: isOn ? 12 : 4,
                                  offset: Offset(0, isOn ? 6 : 2),
                                ),
                              ],
                            ),
                            child: Icon(
                              isOn ? Icons.lightbulb : Icons.lightbulb_outline,
                              color: isOn ? Colors.white : AppColors.secondaryText,
                              size: 30,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'Tap a light to toggle it and its neighbors',
                style: TextStyle(
                  fontSize: 14,
                  color: AppColors.secondaryText,
                  fontStyle: FontStyle.italic,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 10),
            const BannerAdWidget(),
          ],
        ),
      ),
    );
  }
}

