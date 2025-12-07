

import 'dart:convert';

import 'package:chess_mobile/entities/move.dart';
import 'package:chess_mobile/entities/pawn.dart';
import 'package:chess_mobile/entities/pawn.utils.dart';
import 'package:chess_mobile/services/chess_remote.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

// class for IncorrectMoveException
class IncorrectMoveException implements Exception {
  final String message;
  IncorrectMoveException(this.message);
}

class PuzzleSeriesItem {
  final String fen;
  final Move move;
  final List<List<Pawn?>> updatedBoard;
  final PawnColor nextPlayer;
  final List<Move> options; // May we consider to remove this since the updatedBoard already contains possible moves?
  final List<(int, int)> kingThreats;
  final (int, int) hintPosition;
  final String? hintText;
  PuzzleSeriesItem({
    required this.fen,
    required this.move,
    required this.updatedBoard,
    required this.nextPlayer,
    required this.options,
    required this.kingThreats,
    required this.hintPosition,
    this.hintText,
  });

  factory PuzzleSeriesItem.fromJson(Map<String, dynamic> json) {
    // List<Move> options = (json['options'] as List<dynamic>).map<Move>((e) => Move.fromJson(e as Map<String, dynamic>)).toList();
    return PuzzleSeriesItem(
      fen: json['fen'] as String,
      move: Move.fromJson(json['move'] as Map<String, dynamic>),
      updatedBoard: buildBoardFromData(json['updatedBoard'] as List<dynamic>, json['options'] as List<dynamic>),
      nextPlayer: parseCurrentPlayer(json['nextPlayer']),
      options: [], // Might reconsider to remove this
      // options: options,// May we consider to remove this since the updatedBoard already contains possible moves?
      kingThreats: (json['kingThreats'] as List<dynamic>).map<(int, int)>((pos) {
        return (pos[0] as int, pos[1] as int);
      }).toList(),
      hintPosition: (json['hintPosition'][0] as int, json['hintPosition'][1] as int),
      hintText: json['hintText'] as String?,
    );
  }
}

class ChessPuzzleService extends AbstractChessRemoteService {
  final String baseUrl;

  // Specific properties to the puzzle game mode
  late List<PuzzleSeriesItem> puzzleSeries;
  int currentSeriesIndex = 0;

  ChessPuzzleService({required this.baseUrl});

  // Callback to notify the puzzle ends
  late void Function()? onPuzzleCompleted;

  // Callback to notify the move is not correct
  late void Function()? onIncorrectMove;

  // Start a new game
  Future<(List<List<Pawn?>>, String, PawnColor)> newGame() async {
    throw UnimplementedError("Puzzle service can't start new games, use load game instead.");
  }

  // Load a puzzle game
  Future<(List<List<Pawn?>>, String, PawnColor)> loadGame(String gameId) async {
    final response = await http.get(Uri.parse('$baseUrl/chess/puzzle/sample'));
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      // final dynamic initialBoard = data['initialBoard'];
      // Get the first item to initialize the board
      // List<Move> initialMoves = (data['initialMoves'] as List<dynamic>)[0].map<Move>((move) => Move.fromJson(move)).toList();
      List<List<Pawn?>> board = buildBoardFromData(data["board"], []); // No possible move at start, the opponent should move first
      
      PawnColor currentPlayer = parseCurrentPlayer(data['currentPlayer']); // The opponent
      PawnColor winningPlayer = parseWinner(data['winningPlayer']);
      // List<String> solutionMoves = List<String>.from(data['moves']); // Already provided in the series handled below
      String tags = data['tags'];

      // Build puzzle series for the game logic
      puzzleSeries = (data['moveSeries'] as List<dynamic>).map<PuzzleSeriesItem>((item) {
        return PuzzleSeriesItem.fromJson(item as Map<String, dynamic>);
      }).toList();
      return (board, gameId, currentPlayer);
    } else {
      // Handle error
      print("Error ${response.statusCode}, could not load puzzle game state");
      throw Exception('Failed to load puzzle game state');
    }
  }

  Future<void> letOpponentPlay() async {
    // Wait 1 s
    await Future.delayed(const Duration(seconds: 1));
    // This is the equivalent of the socket listener callback in online mode
    // A puzzle specific function to let the opponent play according to the puzzle series
    PuzzleSeriesItem currentItem = puzzleSeries[currentSeriesIndex];

    var updatedBoard = currentItem.updatedBoard;
    Move lastMove = currentItem.move;
    PawnColor currentPlayer = currentItem.nextPlayer;
    List<(int, int)> kingThreats = currentItem.kingThreats;
    GameStatus gameStatus = GameStatus.ONGOING; // To be updated later
    PawnColor? winner; // To be updated later

    // Update current series index
    currentSeriesIndex += 1;

    //PuzzleSeriesItem? nextItem = puzzleSeries.length > currentSeriesIndex + 1
    /*  ? puzzleSeries[currentSeriesIndex + 1]
      : null;*/

    onBoardUpdated!(updatedBoard, lastMove, currentPlayer, kingThreats, gameStatus, winner);
  }

  // Make a move
  // IMPORTANT: MakeMove is intended to be called from the 'board.dart' component
  Future<(List<List<Pawn?>>, String, PawnColor, List<(int, int)>, GameStatus, PawnColor?)> makeMove(String gameId, Move move) async {
    // Try to validate move
    Move expectedMove = puzzleSeries[currentSeriesIndex].move;
    if (move.from != expectedMove.from || move.to != expectedMove.to) {
      throw IncorrectMoveException("Invalid move attempted in puzzle mode.");
    }
    // Instead of sending request to the server, we just trigger artificial move using the onBoardUpdated
    List<List<Pawn?>> updatedBoard = puzzleSeries[currentSeriesIndex].updatedBoard;
    PawnColor nextPlayer = puzzleSeries[currentSeriesIndex].nextPlayer;
    List<(int, int)> kingThreats = puzzleSeries[currentSeriesIndex].kingThreats;
    GameStatus gameStatus = GameStatus.ONGOING;
    PawnColor? winner;
    // Update current series index
    currentSeriesIndex += 1;
    if (currentSeriesIndex >= puzzleSeries.length) {
      print("Game over");
      gameStatus = GameStatus.CHECKMATE; // For now, we consider draw when puzzle is
      winner = nextPlayer; // The player who just played
      (() async {
        // Asynchronous call
        await Future.delayed(const Duration(seconds: 1));
        onPuzzleCompleted?.call();
      })();
    } else {
      (() async {
        // Asynchronous call
        await Future.delayed(const Duration(seconds: 1));
        await letOpponentPlay();
      })();
    }
    return (updatedBoard, gameId, nextPlayer, kingThreats, gameStatus, winner);
  }
}

final puzzleServiceProvider = Provider<AbstractChessRemoteService>((ref) {
  final service = ChessPuzzleService(baseUrl: 'https://sponge-light-manually.ngrok-free.app');
  ref.onDispose(() {
    // service.cleanup();
  });
  return service;
});