

import 'package:chess_mobile/entities/pawn.utils.dart';
import 'package:flutter/widgets.dart';

class ChessPiece extends StatelessWidget {
  final PawnType type;
  final PawnColor color;

  const ChessPiece({required this.type, required this.color});

  @override
  Widget build(BuildContext context) {
    final isWhite = color == PawnColor.WHITE;
    String symbol;
    switch (type) {
      case PawnType.KING:
        symbol = isWhite ? '♔' : '♚';
        break;
      case PawnType.QUEEN:
        symbol = isWhite ? '♕' : '♛';
        break;
      case PawnType.ROOK:
        symbol = isWhite ? '♖' : '♜';
        break;
      case PawnType.BISHOP:
        symbol = isWhite ? '♗' : '♝';
        break;
      case PawnType.KNIGHT:
        symbol = isWhite ? '♘' : '♞';
        break;
      case PawnType.PAWN:
        symbol = isWhite ? '♙' : '♟';
        break;
    }

    return Center(
      child: Text(
        symbol,
        style: TextStyle(
          fontSize: 32,
        ),
      ),
    );
  }
}