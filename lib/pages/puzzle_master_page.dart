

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
        child: Column(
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