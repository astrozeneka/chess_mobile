
import 'dart:convert';

import 'package:chess_mobile/entities/move.dart';
import 'package:chess_mobile/entities/pawn.dart';
import 'package:chess_mobile/entities/pawn.utils.dart';
import 'package:chess_mobile/services/socket.dart';
import 'package:chess_mobile/utils/game.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

PawnColor parseCurrentPlayer(dynamic data) {
  return data == "W" ? PawnColor.WHITE : PawnColor.BLACK;
}

PawnColor parseWinner(dynamic data) {
  return data == "W" ? PawnColor.WHITE : PawnColor.BLACK;
}

List<(int, int)> parsePositionsList(dynamic data) {
  return (data as List<dynamic>).map<(int, int)>((pos) {
    return (pos[0] as int, pos[1] as int);
  }).toList();
}

List<List<Pawn?>> buildBoardFromData(List<dynamic> boardData, List<dynamic> moves) {
  List<List<Pawn?>> board = List.generate(8, (_) => List.filled(8, null));
  for (var i = 0; i < boardData.length; i++) {
    for (var j = 0; j < boardData[i].length; j++) {
      if (boardData[i][j] != null) {
        board[i][j] = Pawn.fromJson(boardData[i][j]);
        List<Move> possibleMoves = moves.where((move) => move["from"][0] == i && move["from"][1] == j)
          .map<Move>((move) => Move.fromJson(move))
          .toList();
        board[i][j] = board[i][j]?.copyWith(possibleMoves: possibleMoves);
      } else {
        board[i][j] = null;
      }
    }
  }
  return board;
}

GameStatus _parseGameStatus(dynamic data) {
  switch (data as String) {
    case "ONGOING":
      return GameStatus.ONGOING;
    case "CHECKMATE":
      return GameStatus.CHECKMATE;
    case "STALEMATE":
      return GameStatus.STALEMATE;
    case "DRAW":
      return GameStatus.DRAW;
    default:
      return GameStatus.ONGOING; // Fallback
  }
}

/**
 * This is an abstract class to manage remote player
 * Can be modified depending on user vs. user(local), user vs. user(online), user vs. AI
 */
class AbstractChessRemoteService {
  // Start a new game
  Future<(List<List<Pawn?>>, String, PawnColor)> newGame() async {
    throw UnimplementedError();
  }

  // Start a new debug game
  Future<(List<List<Pawn?>>, String, PawnColor)> newDebugGame(String debugSlug) async {
    throw UnimplementedError();
  }

  // Load a game
  Future<(List<List<Pawn?>>, String, PawnColor)> loadGame(String gameId) async {
    throw UnimplementedError();
  }

  // Make a move
  Future<(List<List<Pawn?>>, String, PawnColor, List<(int, int)>, GameStatus, PawnColor?)> makeMove(String gameId, Move move) async {
    throw UnimplementedError();
  }

  // Callback To be called when board is updated
  late void Function(List<List<Pawn?>>, Move?, PawnColor, List<(int, int)>, GameStatus, PawnColor?) onBoardUpdated;

  // Callback To be called when board is updated
  void setOnBoardUpdated(void Function(List<List<Pawn?>>, Move?, PawnColor, List<(int, int)>, GameStatus, PawnColor?) callback) {
    onBoardUpdated = callback;
  }
}

class UserVsOnlineUserRemoteService extends AbstractChessRemoteService {
  final String baseUrl;

  SocketService socket;
  SocketChannel? channel;
  // The board 2d array

  final GameType gameType;

  UserVsOnlineUserRemoteService(this.baseUrl, this.socket, this.gameType);

  Future<(List<List<Pawn?>>, String, PawnColor)> newGame() async {
    final response = await http.get(Uri.parse('$baseUrl/chess/new'));
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      // Set the gameid
      String gameId = data['gameId'];

      // Build the board from the data
      List<List<Pawn?>> board = buildBoardFromData(data['board'], data['moves']);
      PawnColor currentPlayer = parseCurrentPlayer(data['currentPlayer']);
      _initSocketConnection(gameId);
      return (board, gameId, currentPlayer);
    } else {
      // Handle error
      print("Error ${response.statusCode}, could not load game state");
      throw Exception('Failed to load game state');
    }
  }

  Future<(List<List<Pawn?>>, String, PawnColor)> newDebugGame(String debugSlug) async {
    // This method doesn't suit a good system design practice
    final response = await http.get(Uri.parse('$baseUrl/chess/new-debug/$debugSlug'));
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      // Set the gameid
      String gameId = data['gameId'];

      // Build the board from the data
      List<List<Pawn?>> board = buildBoardFromData(data['board'], data['moves']);
      PawnColor currentPlayer = parseCurrentPlayer(data['currentPlayer']);
      _initSocketConnection(gameId);
      return (board, gameId, currentPlayer);
    } else {
      // Handle error
      print("Error ${response.statusCode}, could not load debug game state");
      throw Exception('Failed to load debug game state');
    }
  }

  Future<(List<List<Pawn?>>, String, PawnColor)> loadGame(String gameId) async {
    final response = await http.get(Uri.parse('$baseUrl/chess/load/$gameId'));
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      // Build the board from the data
      List<List<Pawn?>> board = buildBoardFromData(data['board'], data['moves']);
      PawnColor currentPlayer = parseCurrentPlayer(data['currentPlayer']);
      _initSocketConnection(gameId);
      return (board, gameId, currentPlayer);
    } else {
      // Handle error
      print("Error ${response.statusCode}, could not load game state");
      throw Exception('Failed to load game state');
    }
  }

  void _initSocketConnection(String gameId) {
    cleanup(); // Only one channel at a time
    channel = SocketChannel(SocketChannelType.onlineGame, gameId);
    socket.joinChannel(channel!, (data) {
      if (gameId != data['gameId']) return;
      print("Received socket data for game $gameId, channel: ${channel!.name}");
      // To implement: handle incoming socket data
      /*
      gameId: chessGame.id,
            ...chessBoard.serialize(),
            moves: chessBoard.getMoves(),
            lastMoved: moveResult
            */
      // Dummy piece move for testing (an animation should be triggered here)
      var newBoard = buildBoardFromData(data['board'], data['moves']);
      Move lastMove = Move.fromJson(data['lastMove']);
      PawnColor currentPlayer = parseCurrentPlayer(data['currentPlayer']);
      List<(int, int)> kingThreats = parsePositionsList(data['kingThreats']);
      GameStatus gameStatus = _parseGameStatus(data['gameStatus']);
      PawnColor? winner = data['winner'] != null ? parseWinner(data['winner']) : null;
      onBoardUpdated!(newBoard, lastMove, currentPlayer, kingThreats, gameStatus, winner);

    });
  }

  void cleanup() {
    if (channel != null) {
      socket.leaveChannel(channel!);
    }
    channel = null;
  }

  @override
  Future<(List<List<Pawn?>>, String, PawnColor, List<(int, int)>, GameStatus, PawnColor?)> makeMove(String gameId, Move move) async {
    final response = await http.post(
      Uri.parse('$baseUrl/chess/move/$gameId'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'move': move.toJson(),
      }),
    );

    if (response.statusCode == 201) { //201 is the response of POST generally
      // Move was successful
      // Normally a new game board is returned by the server
      /* return {
            gameId: chessGame.id,
            ...chessBoard.serialize(),
            moves: chessBoard.getMoves(),
            lastMoved: moveResult // The new position of the moved piece
        } */

      final data = jsonDecode(response.body);
      List<List<Pawn?>> board = buildBoardFromData(data['board'], data['moves']);
      PawnColor currentPlayer = parseCurrentPlayer(data['currentPlayer']);
      List<(int, int)> kingThreats = parsePositionsList(data['kingThreats']);
      GameStatus gameStatus = _parseGameStatus(data['gameStatus']);
      PawnColor? winner = data['winner'] != null ? parseWinner(data['winner']) : null;
      return (board, gameId, currentPlayer, kingThreats, gameStatus, winner);
    } else {
      // Handle error
      print("Error ${response.statusCode}, could not make move");
      throw Exception('Failed to make move');
    }
  }
}
  
final userVsOnlineUserRemoteServiceProvider = Provider.family<UserVsOnlineUserRemoteService, GameType>((ref, gameType) {

  // Initialize and connect socket
  final socket = ref.read(socketServiceProvider);
  socket.connect();

  // Channel is jointed after game creation/loading
  /*SocketChannel channel = SocketChannel(SocketChannelType.onlineGame, "chessboard"); 
  ref.onDispose(() {
    socket.leaveChannel(channel);
  });
  socket.joinChannel(channel, (data) {
    if (!ref.mounted) return;
  });*/
  
  // To review later
  /*onSocketData(data) {
    if (!ref.mounted) return;
    print("Received socket data: $data");
    // To implement: handle incoming socket data
  }*/
  final service = UserVsOnlineUserRemoteService('https://sponge-light-manually.ngrok-free.app', socket, gameType);
  ref.onDispose(() {
    service.cleanup();
  });
  
  // That way, during testing, only the 'socketService' is mocked, no need to mock the entire 'ref'
  return service;

});