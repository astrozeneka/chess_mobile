import 'package:chess_mobile/entities/pawn.utils.dart';
import 'package:flutter/material.dart';

class GameOverPopup extends StatelessWidget {
  final GameStatus gameStatus;
  final PawnColor? winner;
  final VoidCallback onEndGame;
  final VoidCallback onViewBoard;

  const GameOverPopup({
    super.key,
    required this.gameStatus,
    required this.winner,
    required this.onEndGame,
    required this.onViewBoard,
  });

  String _getTitle() {
    switch (gameStatus) {
      case GameStatus.CHECKMATE:
        return 'Checkmate!';
      case GameStatus.STALEMATE:
        return 'Stalemate';
      case GameStatus.DRAW:
        return 'Draw';
      default:
        return 'Game Over';
    }
  }

  String _getMessage() {
    if (gameStatus == GameStatus.CHECKMATE && winner != null) {
      return '${winner == PawnColor.WHITE ? 'White' : 'Black'} wins!';
    } else if (gameStatus == GameStatus.STALEMATE) {
      return 'No legal moves available';
    } else if (gameStatus == GameStatus.DRAW) {
      return 'The game is a draw';
    }
    return 'Game ended';
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(_getTitle()),
      content: Text(_getMessage()),
      actions: [
        TextButton(
          onPressed: onViewBoard,
          child: const Text('View Board'),
        ),
        TextButton(
          onPressed: onEndGame,
          child: const Text('End Game'),
        ),
      ],
    );
  }
}
