

import 'package:chess_mobile/pages/puzzle_detail_page.dart';
import 'package:chess_mobile/utils/game.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PuzzleMasterPage extends ConsumerStatefulWidget {
  const PuzzleMasterPage({super.key});

  @override
  ConsumerState<PuzzleMasterPage> createState() => _PuzzleMasterPageState();
}

class _PuzzleMasterPageState extends ConsumerState<PuzzleMasterPage> {
  
  @override
  Widget build(BuildContext context) {
    // Generate random value for gameId
    final String gameId = DateTime.now().millisecondsSinceEpoch.toString();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Chess Puzzles'),
      ),
      body: Center(
<<<<<<< Updated upstream
        child: Column(
=======
        child: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFFF5F7FA), Color(0xFFE8EAF0), Color(0xFFFFFFFF)],
            ),
          ),
          child: SafeArea(
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: isTablet ? 80.0 : 24.0,
                    vertical: 20.0,
                  ),
                  child: Column(
                    children: [
                      SizedBox(height: isTablet ? 60 : 40),

                      // Chess Crown Icon/Logo
                      _buildChessLogo(),

                      const SizedBox(height: 24),

                      // Title Section
                      _buildTitleSection(),

                      SizedBox(height: isTablet ? 60 : 40),

                      // Main Action Buttons
                      _buildActionButtons(gameId, isTablet),

                      SizedBox(height: isTablet ? 100 : 80),

                      // Footer
                      Text(
                        'Built with ♥ by CodeCrane team',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 14,
                          color: const Color(0xFF1A1A2E).withOpacity(0.4),
                          letterSpacing: 0.3,
                        ),
                      ),

                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildChessLogo() {
    return TweenAnimationBuilder(
      duration: const Duration(milliseconds: 1000),
      tween: Tween<double>(begin: 0, end: 1),
      builder: (context, double value, child) {
        return Transform.scale(
          scale: value,
          child: Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(
                colors: [Color(0xFF1A1A2E), Color(0xFF2C3E50)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF1A1A2E).withOpacity(0.3),
                  blurRadius: 20,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: const Center(
              child: Text(
                '♔',
                style: TextStyle(fontSize: 72, color: Color(0xFFFFD700)),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildTitleSection() {
    return Column(
      children: [
        const Text(
          'Castle Puzzles',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 36,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1A1A2E),
            letterSpacing: 1.2,
            height: 1.2,
          ),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          decoration: BoxDecoration(
            color: const Color(0xFF1A1A2E).withOpacity(0.05),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: const Color(0xFF1A1A2E).withOpacity(0.1),
              width: 1,
            ),
          ),
          child: const Text(
            'Sharpen Your Mind, Master the Game',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              color: Color(0xFF64748B),
              letterSpacing: 0.5,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildActionButtons(String gameId, bool isTablet) {
    return Column(
      children: [
        // Play Button
        _buildPrimaryButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => PuzzleDetailPage(
                  gameType: GameType(mode: GameMode.PUZZLE, gameId: gameId),
                ),
              ),
            );
          },
          icon: Icons.play_circle_filled,
          label: 'Play',
          gradient: const LinearGradient(
            colors: [Color(0xFF1A1A2E), Color(0xFF2C3E50)],
          ),
          isTablet: isTablet,
        ),

        const SizedBox(height: 16),

        // About Us Button
        _buildSecondaryButton(
          onPressed: _launchURL,
          icon: Icons.info_outline,
          label: 'About Us',
          isTablet: isTablet,
        ),
      ],
    );
  }

  Widget _buildPrimaryButton({
    required VoidCallback onPressed,
    required IconData icon,
    required String label,
    required Gradient gradient,
    required bool isTablet,
  }) {
    return Container(
      width: isTablet ? 400 : double.infinity,
      height: 70,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF1A1A2E).withOpacity(0.2),
            blurRadius: 15,
            spreadRadius: 0,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        child: Ink(
          decoration: BoxDecoration(
            gradient: gradient,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Container(
            alignment: Alignment.center,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, color: Colors.white, size: 32),
                const SizedBox(width: 12),
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 1.0,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSecondaryButton({
    required VoidCallback onPressed,
    required IconData icon,
    required String label,
    required bool isTablet,
  }) {
    return Container(
      width: isTablet ? 400 : double.infinity,
      height: 60,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFF1A1A2E).withOpacity(0.3),
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF1A1A2E).withOpacity(0.08),
            blurRadius: 10,
            spreadRadius: 0,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: const Color(0xFF1A1A2E),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          elevation: 0,
        ),
        child: Row(
>>>>>>> Stashed changes
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Welcome to the Puzzle Master!',
              style: TextStyle(fontSize: 24),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // Go to detail
                Navigator.push(context,
                  MaterialPageRoute(
                    builder: (context) => PuzzleDetailPage(gameType: GameType(mode: GameMode.PUZZLE, gameId: gameId),),
                  ),
                );
              },
              child: const Text('Start Solving Puzzles'),
            ),
          ],
        ),
      ),
    );
  }
}