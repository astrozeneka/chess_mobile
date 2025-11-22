
import 'dart:convert';

import 'package:chess_mobile/notifiers/chessboard.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:chess_mobile/components/board.dart';
import 'package:http/http.dart' as http;

class Game extends ConsumerStatefulWidget {
  const Game({super.key, required this.gameId});

  final String gameId;

  @override
  ConsumerState<Game> createState() => _GameState();
}

class _GameState extends ConsumerState<Game> {

  @override
  initState() {
    super.initState();

    // Initialize game state (one call for each gameId)
    // Read the notifier ref.read(chessboardNotifierProvider(widget.gameId).notifier);
    final chessboardNotifier = ref.read(chessboardNotifierProvider(widget.gameId).notifier);

    // Start a new game
    loadGame();
  }

  loadGame() async {
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Chessboard'),
      ),
      body: ChessBoard(gameId: widget.gameId),
    );
  }
}