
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

  const GameType({required this.mode, this.gameId, this.debugSlug});

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is GameType &&
        other.mode == mode &&
        other.gameId == gameId &&
        other.debugSlug == debugSlug;
  }

  @override
  int get hashCode => mode.hashCode ^ gameId.hashCode ^ debugSlug.hashCode;
}