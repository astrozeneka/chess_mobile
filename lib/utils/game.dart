
enum GameMode {
  USER_VS_ONLINE_USER,
  // To add later
  PUZZLE
}

// Gametype
class GameType {
  final GameMode mode;
  final String? gameId; // null for new game
  final String? debugSlug; // null for normal games (only used for debugging)

  GameType({required this.mode, this.gameId, this.debugSlug});
}