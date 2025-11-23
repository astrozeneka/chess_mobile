
enum GameMode {
  USER_VS_ONLINE_USER,
  // To add later
}

// Gametype
class GameType {
  final GameMode mode;
  final String? gameId; // null for new game

  GameType({required this.mode, this.gameId});
}