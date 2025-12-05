import 'package:chess_mobile/components/chess_piece.dart';
import 'package:chess_mobile/entities/move.dart';
import 'package:chess_mobile/entities/pawn.utils.dart';
import 'package:flutter/material.dart';

class PromotionDialog extends StatelessWidget {
  final List<Move> moves;
  final PawnColor pawnColor;

  const PromotionDialog({
    super.key,
    required this.moves,
    required this.pawnColor,
  });

  static Future<Move?> show(
    BuildContext context,
    List<Move> moves,
    PawnColor pawnColor,
  ) {
    return showDialog<Move>(
      context: context,
      barrierDismissible: false,
      builder: (context) => PromotionDialog(
        moves: moves,
        pawnColor: pawnColor,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Map promotion moves to their piece types
    final promotionOptions = [
      PawnType.QUEEN,
      PawnType.ROOK,
      PawnType.BISHOP,
      PawnType.KNIGHT,
    ];

    return AlertDialog(
      title: const Text('Choose Promotion'),
      content: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: promotionOptions.map((pieceType) {
          return GestureDetector(
            onTap: () {
              // Find the corresponding move for this piece type
              // Since we don't have piece type info in Move, we'll assume
              // the moves are ordered as Queen, Rook, Bishop, Knight
              final index = promotionOptions.indexOf(pieceType);
              if (index < moves.length) {
                Navigator.of(context).pop(moves[index]);
              }
            },
            child: Container(
              width: 60,
              height: 60,
              margin: const EdgeInsets.symmetric(horizontal: 4),
              child: ChessPiece(
                type: pieceType,
                color: pawnColor,
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
