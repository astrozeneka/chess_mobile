

import 'dart:convert';

import 'package:chess_mobile/entities/move.dart';
import 'package:chess_mobile/entities/pawn.dart';
import 'package:chess_mobile/pages/game.dart';
import 'package:chess_mobile/services/chess_remote.dart';
import 'package:chess_mobile/services/socket.dart';
import 'package:chess_mobile/utils/game.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

/**
 * Here will be managed state and communication between the chess UI and the server
 */
class ChessboardState {
  final GameType gameType;
  final bool isLoading;
  final List<List<Pawn?>> board;
  // To implement
  ChessboardState({required this.gameType, this.board = const [], this.isLoading = false});
  // CopyWith method
  ChessboardState copyWith({
    GameType? gameType,
    List<List<Pawn?>>? board,
    bool? isLoading,
  }) {
    return ChessboardState(
      gameType: gameType ?? this.gameType,
      board: board ?? this.board,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

class ChessboardNotifier extends Notifier<ChessboardState> {
  ChessboardNotifier(this.gameType);
  final GameType gameType;

  @override
  ChessboardState build() {
    return ChessboardState(gameType: gameType, isLoading: true);
  }

  /// This function needs to be called explicitly to start or load a game configuration
  Future<void> startOrLoadGame() async {
    // To implement
    // similar to _loadMessages(), this will load initial state of data (from server or from memory (later on))
    // state = state.copyWith(isLoading: true);
    print("Start or load game");
    final chessRemote = ref.read(userVsOnlineUserRemoteServiceProvider);
    // state = state.copyWith(isLoading: true);
    if (state.gameType.gameId == null) {
      // Start a new game
      final (board, gameId) = await chessRemote.newGame();
      GameType gameType = GameType(mode: GameMode.USER_VS_ONLINE_USER, gameId: gameId);
      state = state.copyWith(board: board, isLoading: false, gameType: gameType);
    } else {
      // Resume an existing online game
      final (board, gameId) = await chessRemote.loadGame(state.gameType.gameId!);
      GameType gameType = GameType(mode: GameMode.USER_VS_ONLINE_USER, gameId: gameId); // Useless but for consistency
      state = state.copyWith(board: board, isLoading: false, gameType: gameType);
    }
    // Set callback for board updates
    chessRemote.setOnBoardUpdated((newBoard, lastMove) {
      // TODO, the lastMove can be used to trigger animations
      state = state.copyWith(board: newBoard);
    });
  }

  // Utility functions goes here
  Future<(int, int)> makeMove(Pawn pawn, Move move) async {
    // print("Making move from ${move.from} to ${move.to}");
    List<List<Pawn?>> board = await ref.read(userVsOnlineUserRemoteServiceProvider)
        .makeMove(state.gameType.gameId!, move);
    state = state.copyWith(board: board);
    
    // Set board state locally (for testing)
    // Move pawn from old position to new position

    /*final newBoard = state.board.map((row) => [...row]).toList();
    
    newBoard[move.to.$1][move.to.$2] = pawn;
    newBoard[move.from.$1][move.from.$2] = null;
    state = state.copyWith(board: newBoard);*/

    return move.to;
  }
}

// The simpliest possible with game_id
final chessboardNotifierProvider = NotifierProvider.autoDispose.family<ChessboardNotifier, ChessboardState, GameType>(
  (gameType) {
    return ChessboardNotifier(gameType);
  }
);