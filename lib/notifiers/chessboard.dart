

import 'dart:convert';

import 'package:chess_mobile/entities/pawn.dart';
import 'package:chess_mobile/services/chess_remote.dart';
import 'package:chess_mobile/services/socket.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

/**
 * Here will be managed state and communication between the chess UI and the server
 */
class ChessboardState {
  final String game_id;
  final List<List<Pawn?>> board;
  // To implement
  ChessboardState({required this.game_id, this.board = const []});
  // CopyWith method
  ChessboardState copyWith({
    String? game_id,
    List<List<Pawn?>>? board,
  }) {
    return ChessboardState(
      game_id: game_id ?? this.game_id,
      board: board ?? this.board,
    );
  }
}

class ChessboardNotifier extends Notifier<ChessboardState> {
  ChessboardNotifier(this.game_id);
  final String game_id;

  @override
  ChessboardState build() {
    print("Building ChessboardNotifier for game_id: $game_id");
    // Initial setup
    _initSocketConnection();
    _initBoard();
    // To implement
    return ChessboardState(game_id: game_id);
  }

  Future<void> _initBoard() async {
    // To implement
    // similar to _loadMessages(), this will load initial state of data (from server or from memory (later on))

    final chessRemote = ref.read(userVsOnlineUserRemoteServiceProvider);
    final board = await chessRemote.newGame();
    state = state.copyWith(board: board);
  }

  void _initSocketConnection() async {
    final socket = ref.read(socketServiceProvider);
    await socket.connect();
    SocketChannel channel = SocketChannel(SocketChannelType.nil, "chessboard"); // To update later since our code has been copied from the instant messaging app
    ref.onDispose(() {
      socket.leaveChannel(channel);
    });
    socket.joinChannel(channel, (data) {
      if (!ref.mounted) return;

    });
  }

  // Utility functions goes here
  // ...
  Future<void> foo() async {
    // To implement
    print("Foo");
  }
}

// The simpliest possible with game_id
final chessboardNotifierProvider = NotifierProvider.autoDispose.family<ChessboardNotifier, ChessboardState, String>(
  (game_id) {
    return ChessboardNotifier(game_id);
  }
);