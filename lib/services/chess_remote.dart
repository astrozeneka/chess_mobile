
import 'dart:convert';

import 'package:chess_mobile/entities/move.dart';
import 'package:chess_mobile/entities/pawn.dart';
import 'package:chess_mobile/entities/pawn.utils.dart';
import 'package:chess_mobile/services/socket.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

/**
 * This is an abstract class to manage remote player
 * Can be modified depending on user vs. user(local), user vs. user(online), user vs. AI
 */
class AbstractChessRemoteService {
  // Start a new game
  Future<(List<List<Pawn?>>, String)> newGame() async {
    throw UnimplementedError();
  }

  // Make a move
  Future<void> makeMove(String gameId, Move move) async {
    throw UnimplementedError();
  }
}

class UserVsOnlineUserRemoteService extends AbstractChessRemoteService {
  final String baseUrl;

  SocketService socket;
  // The board 2d array

  UserVsOnlineUserRemoteService(this.baseUrl, this.socket);

  Future<(List<List<Pawn?>>, String)> newGame() async {
    final response = await http.get(Uri.parse('$baseUrl/chess/new'));
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      // Set the gameid
      String gameId = data['gameId'];

      // Build the board from the data
      List<List<Pawn?>> board = _buildBoardFromData(data['board'], data['moves']);
      return (board, gameId);
    } else {
      // Handle error
      print("Error ${response.statusCode}, could not load game state");
      throw Exception('Failed to load game state');
    }
  }

  Future<(List<List<Pawn?>>, String)> loadGame(String gameId) async {
    final response = await http.get(Uri.parse('$baseUrl/chess/load/$gameId'));
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      // Build the board from the data
      List<List<Pawn?>> board = _buildBoardFromData(data['board'], data['moves']);
      return (board, gameId);
    } else {
      // Handle error
      print("Error ${response.statusCode}, could not load game state");
      throw Exception('Failed to load game state');
    }
  }

  Future<List<List<Pawn?>>> makeMove(String gameId, Move move) async {
    print("-");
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
      return _buildBoardFromData(data['board'], data['moves']);
    } else {
      // Handle error
      print("Error ${response.statusCode}, could not make move");
      throw Exception('Failed to make move');
    }
  }

  List<List<Pawn?>> _buildBoardFromData(List<dynamic> boardData, List<dynamic> moves) {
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
}

final userVsOnlineUserRemoteServiceProvider = Provider<UserVsOnlineUserRemoteService>((ref) {

  // Initialize and connect socket
  final socket = ref.read(socketServiceProvider);
  socket.connect();
  SocketChannel channel = SocketChannel(SocketChannelType.nil, "chessboard"); 
  ref.onDispose(() {
    socket.leaveChannel(channel);
  });
  socket.joinChannel(channel, (data) {
    if (!ref.mounted) return;
  });
  
  // That way, during testing, only the 'socketService' is mocked, no need to mock the entire 'ref'
  return UserVsOnlineUserRemoteService('https://sponge-light-manually.ngrok-free.app', socket);

});