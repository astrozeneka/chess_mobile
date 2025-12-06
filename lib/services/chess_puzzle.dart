

import 'dart:convert';

import 'package:chess_mobile/entities/move.dart';
import 'package:chess_mobile/entities/pawn.dart';
import 'package:chess_mobile/entities/pawn.utils.dart';
import 'package:chess_mobile/services/chess_remote.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

class ChessPuzzleService extends AbstractChessRemoteService {
  final String baseUrl;

  ChessPuzzleService({required this.baseUrl});

  // Start a new game
  Future<(List<List<Pawn?>>, String, PawnColor)> newGame() async {
    throw UnimplementedError("Puzzle service can't start new games, use load game instead.");
  }

  // Load a puzzle game
  Future<(List<List<Pawn?>>, String, PawnColor)> loadGame(String gameId) async {
    final response = await http.get(Uri.parse('$baseUrl/chess/puzzle/sample'));
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      print("Data loaded");
      throw UnimplementedError("Puzzle loading not implemented yet.");
    } else {
      // Handle error
      print("Error ${response.statusCode}, could not load puzzle game state");
      throw Exception('Failed to load puzzle game state');
    }
  }

  // Make a move
  Future<(List<List<Pawn?>>, String, PawnColor, List<(int, int)>, GameStatus, PawnColor?)> makeMove(String gameId, Move move) async {
    throw UnimplementedError();
  }
}

final puzzleServiceProvider = Provider<AbstractChessRemoteService>((ref) {
  final service = ChessPuzzleService(baseUrl: 'https://sponge-light-manually.ngrok-free.app');
  ref.onDispose(() {
    // service.cleanup();
  });
  return service;
});