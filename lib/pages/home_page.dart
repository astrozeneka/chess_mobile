

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chess Home'),
      ),
      body: Center(
        // Puzzle
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Solve puzzle
            ElevatedButton(
              onPressed: () {
                // Navigate to puzzle page
                Navigator.pushNamed(context, '/puzzle');
              },
              child: const Text('Solve Chess Puzzle'),
            ),
            const SizedBox(height: 20),
            // Play vs. AI
            ElevatedButton(
              onPressed: () {
                // Navigate to game page with AI
                /*Navigator.pushNamed(
                  context,
                  '/game',
                  arguments: {'gameType': GameType.vsAI()},
                );*/
              },
              child: const Text('Play vs. AI'),
            ),
            const SizedBox(height: 20),
            // Play with friend
            ElevatedButton(
              onPressed: () {
                // Navigate to game page with friend
                /*Navigator.pushNamed(
                  context,
                  '/game',
                  arguments: {'gameType': GameType.onlineMultiplayer()},
                );*/
              },
              child: const Text('Play with Friend'),
            ),
          ],
        ),
        
        
      ),
    );
  }
}