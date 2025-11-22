
import 'dart:convert';

import 'package:chess_mobile/entities/pawn.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;


/**
 * This is an abstract class to manage remote player
 * Can be modified depending on user vs. user(local), user vs. user(online), user vs. AI
 */
class AbstractChessRemoteService {
  
}

class UserVsOnlineUserRemoteService extends AbstractChessRemoteService {
  final String baseUrl;
  // The board 2d array

  UserVsOnlineUserRemoteService(this.baseUrl);

  Future<List<List<Pawn?>>> newGame() async {
    List<List<Pawn?>>  board = List.generate(8, (_) => List.filled(8, null));
    final response = await http.get(Uri.parse('$baseUrl/chess/new'));
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      for (var i = 0; i < data['board'].length; i++){ // Expected to be 8
        for (var j = 0; j < data['board'][i].length; j++){ // Expected to be 8
          if (data['board'][i][j] != null) {
            board[i][j] = Pawn.fromJson(data['board'][i][j]);
          } else {
            board[i][j] = null;
          }
        }
      }
      return board;
    } else {
      // Handle error
      print("Error ${response.statusCode}, could not load game state");
      throw Exception('Failed to load game state');
    }
  }
}

final userVsOnlineUserRemoteServiceProvider = Provider<UserVsOnlineUserRemoteService>((ref) {
  return UserVsOnlineUserRemoteService('https://sponge-light-manually.ngrok-free.app');
});