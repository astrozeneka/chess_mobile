
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:chess_mobile/components/board.dart';
import 'package:http/http.dart' as http;

class Game extends ConsumerStatefulWidget {
  const Game({super.key});

  @override
  ConsumerState<Game> createState() => _GameState();
}

class _GameState extends ConsumerState<Game> {

  @override
  initState() {
    super.initState();

    // Start a new game
    loadGame();
  }

  loadGame() async {
    final response = await http.get(Uri.parse('https://sponge-light-manually.ngrok-free.app/chess/new'));
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      print("Game state loaded");
    } else {
      // Handle error
      print("Error ${response.statusCode}, could not load game state");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Chessboard'),
      ),
      body: const ChessBoard(),
    );
  }
}