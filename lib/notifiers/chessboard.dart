

import 'dart:convert';

import 'package:chess_mobile/entities/move.dart';
import 'package:chess_mobile/entities/pawn.dart';
import 'package:chess_mobile/entities/pawn.utils.dart';
import 'package:chess_mobile/pages/game.dart';
import 'package:chess_mobile/services/chess_puzzle.dart';
import 'package:chess_mobile/services/chess_remote.dart';
import 'package:chess_mobile/services/socket.dart';
import 'package:chess_mobile/utils/game.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

/// Callback type for handling remote piece animations
typedef AnimationCallback = Future<void> Function(Pawn pawn, Move move);

/**
 * Here will be managed state and communication between the chess UI and the server
 */
class ChessboardState {
  final GameType gameType;
  final bool isLoading;
  final List<List<Pawn?>> board;
  final PawnColor? currentPlayer;
  final List<(int, int)>? kingThreats;
  final GameStatus gameStatus;
  final PawnColor? winner;
  // To implement
  ChessboardState({
    required this.gameType,
    this.board = const [],
    this.isLoading = false,
    this.currentPlayer,
    this.kingThreats,
    this.gameStatus = GameStatus.ONGOING,
    this.winner,
  });
  // CopyWith method
  ChessboardState copyWith({
    GameType? gameType,
    List<List<Pawn?>>? board,
    bool? isLoading,
    PawnColor? currentPlayer,
    List<(int, int)>? kingThreats,
    GameStatus? gameStatus,
    PawnColor? winner,
  }) {
    return ChessboardState(
      gameType: gameType ?? this.gameType,
      board: board ?? this.board,
      isLoading: isLoading ?? this.isLoading,
      currentPlayer: currentPlayer ?? this.currentPlayer,
      kingThreats: kingThreats ?? this.kingThreats,
      gameStatus: gameStatus ?? this.gameStatus,
      winner: winner ?? this.winner,
    );
  }
}

class ChessboardNotifier extends Notifier<ChessboardState> {
  ChessboardNotifier(this.gameType){
    print("=====>>>>> ChessboardNotifier initialized with gameType: ${gameType.mode}, gameId: ${gameType.gameId} <<<<<=====");
  }
  final GameType gameType;

  /// Callback for animating remote piece movements
  AnimationCallback? _onRemotePieceMoved;

  /// A property to keep track of the last move performed: this avoid a double animation
  Move? _lastMovePerformed;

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
    AbstractChessRemoteService chessRemote = ref.read(chessRemoteServiceProvider(state.gameType));
    // state = state.copyWith(isLoading: true);
    if (state.gameType.gameId == null) { // new game
      if (state.gameType.debugSlug == null) { // New game
        final (board, gameId, currentPlayer) = await chessRemote.newGame();
        GameType gameType = GameType(mode: GameMode.USER_VS_ONLINE_USER, gameId: gameId);
        state = state.copyWith(board: board, isLoading: false, gameType: gameType, currentPlayer: currentPlayer);
      } else { // debug mode
        final (board, gameId, currentPlayer) = await chessRemote.newDebugGame(state.gameType.debugSlug!);
        GameType gameType = GameType(mode: GameMode.USER_VS_ONLINE_USER, gameId: gameId);
        state = state.copyWith(board: board, isLoading: false, gameType: gameType, currentPlayer: currentPlayer);
      }
    } else {
      // Resume an existing online game
      final (board, gameId, currentPlayer) = await chessRemote.loadGame(state.gameType.gameId!);
      GameType gameTypeWithId = GameType(mode: gameType.mode, gameId: gameId); // Useless but for consistency
      state = state.copyWith(board: board, isLoading: false, gameType: gameTypeWithId, currentPlayer: currentPlayer); // <---
    }

    // Configure listener for remote piece moves
    chessRemote.setOnBoardUpdated((newBoard, lastMove, currentPlayer, kingThreats, gameStatus, winner) async {
      // Object equality is possible thanks to freezed data class
      if (_lastMovePerformed != null && lastMove != null && _lastMovePerformed == lastMove) {
        return;
      }
      if (_onRemotePieceMoved != null && lastMove != null) {
        final movedPiece = newBoard[lastMove.to.$1][lastMove.to.$2];
        if (movedPiece != null) {
          // await _onRemotePieceMoved!(movedPiece, lastMove);
          // currentPlayer ?
          state = state.copyWith(board: newBoard, kingThreats: kingThreats, gameStatus: gameStatus, winner: winner); // Update state in two steps to null-check error
          await _onRemotePieceMoved!(movedPiece, lastMove);
        }
      }
      state = state.copyWith(currentPlayer: currentPlayer, gameStatus: gameStatus, winner: winner); // Switch player
    });
  }

  /// Register a callback to be called when a remote piece is moved
  void registerAnimationCallback(AnimationCallback callback) {
    _onRemotePieceMoved = callback;
  }

  /// Unregister the animation callback
  void unregisterAnimationCallback() {
    _onRemotePieceMoved = null;
  }

  // Utility functions goes here
  Future<(int, int)> makeMove(Pawn pawn, Move move) async {
    // Simulate the board update (to fix the animation blink issue)
    List<List<Pawn?>> newBoard = state.board.map((row) => [...row]).toList();
    newBoard[move.to.$1][move.to.$2] = pawn;
    newBoard[move.from.$1][move.from.$2] = null;
    state = state.copyWith(board: newBoard);

    // Keep track of last move performed
    _lastMovePerformed = move;

    // Send the 'move' action to the server
    print("~~~~");
    AbstractChessRemoteService chessRemote = ref.read(chessRemoteServiceProvider(state.gameType));
    print("~~~~");
    final (board, _, currentPlayer, kingThreats, gameStatus, winner) = await chessRemote
        .makeMove(state.gameType.gameId!, move);
    state = state.copyWith(board: board, currentPlayer: currentPlayer, kingThreats: kingThreats, gameStatus: gameStatus, winner: winner);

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

// The family provider
final chessRemoteServiceProvider = Provider.family<AbstractChessRemoteService, GameType>((ref, gameType) {
  switch (gameType.mode) {
    case GameMode.USER_VS_ONLINE_USER:
      return ref.read(userVsOnlineUserRemoteServiceProvider(gameType));
    // To implement later
    case GameMode.PUZZLE:
      return ref.read(puzzleServiceProvider(gameType));
    default:
      throw UnimplementedError("Game mode not implemented yet");
  }
});