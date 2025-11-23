

import 'dart:convert';

import 'package:chess_mobile/entities/game.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

class GameServerState {
  final bool isLoading;
  List<Game>? onlineGames;

  GameServerState({this.isLoading = false, this.onlineGames});

  GameServerState copyWith({
    bool? isLoading,
    List<Game>? onlineGames,
  }) {
    return GameServerState(
      isLoading: isLoading ?? this.isLoading,
      onlineGames: onlineGames ?? this.onlineGames,
    );
  }
}

class GameServerNotifier extends Notifier<GameServerState> {
  final String baseUrl;

  GameServerNotifier(this.baseUrl);

  @override
  GameServerState build() {
    // To implement
    return GameServerState(isLoading: true);
  }

  // Online game list will be displayed here
  Future<void> loadOnlineGameList() async {
    var response = await http.get(Uri.parse('$baseUrl/chess/'));
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      // Parse the response and update state
      var onlineGames = <Game>[];
      for (var game in data['games']) {
        onlineGames.add(Game.fromJson(game));
      }
      state = state.copyWith(onlineGames: onlineGames);
    } else {
      // Handle error
      print("Error ${response.statusCode}, could not load online game list");
    }
    state = state.copyWith(isLoading: false);
  }

  // Other game loading functions will be added here

}

final gameServerNotifierProvider = NotifierProvider<GameServerNotifier, GameServerState>(
  () => GameServerNotifier('https://sponge-light-manually.ngrok-free.app'),
);