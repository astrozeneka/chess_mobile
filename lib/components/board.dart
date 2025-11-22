import 'package:chess_mobile/notifiers/chessboard.dart';
import 'package:chess_mobile/entities/pawn.dart';
import 'package:chess_mobile/entities/pawn.utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ChessBoard extends ConsumerStatefulWidget {
  const ChessBoard({super.key, required this.gameId});
  final String gameId;
  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _ChessBoardState();
}

class _ChessBoardState extends ConsumerState<ChessBoard> {
  (int, int)? selectedPosition;

  String _getPieceSymbol(PawnType type, PawnColor color) {
    final isWhite = color == PawnColor.WHITE;
    switch (type) {
      case PawnType.KING:
        return isWhite ? '♔' : '♚';
      case PawnType.QUEEN:
        return isWhite ? '♕' : '♛';
      case PawnType.ROOK:
        return isWhite ? '♖' : '♜';
      case PawnType.BISHOP:
        return isWhite ? '♗' : '♝';
      case PawnType.KNIGHT:
        return isWhite ? '♘' : '♞';
      case PawnType.PAWN:
        return isWhite ? '♙' : '♟';
    }
  }

  @override
  void initState() {
    super.initState();
    selectedPosition = null;
  }

  @override
  Widget build(BuildContext context) {
    final List<List<Pawn?>> board = ref.watch(chessboardNotifierProvider(widget.gameId).select((state) => state.board));
    // a loading state can be used for better UX (do later)

    return LayoutBuilder(
      builder: (context, constraints) {
        double squareSize = constraints.maxWidth / 8;

        return Stack(
          children: [
            // Board grid
            GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 8,
              ),
              itemCount: 64,
              itemBuilder: (context, index) {
                int row = index ~/ 8;
                int col = index % 8;
                bool isLight = (row + col) % 2 == 0;

                return Container(
                  color: isLight ? Colors.grey[100] : Colors.grey[700],
                );
              },
            ),
            // Highlight layer
            if (selectedPosition != null) ...[
              Positioned(
                left: selectedPosition!.$2 * squareSize,
                top: selectedPosition!.$1 * squareSize,
                width: squareSize,
                height: squareSize,
                child: Container(
                  color: Colors.green.withAlpha(100),
                ),
              ),
            ],
            // Render pieces from board
            ...board.asMap().entries.expand((rowEntry) {
              int row = rowEntry.key;
              List<Pawn?> rowPawns = rowEntry.value;
              return rowPawns.asMap().entries.map((colEntry) {
                int col = colEntry.key;
                final pawn = colEntry.value;

                if (pawn == null) return const SizedBox.shrink();

                return Positioned(
                  left: col * squareSize,
                  top: row * squareSize,
                  width: squareSize,
                  height: squareSize,
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedPosition = (row, col);
                        // pawn.possibleMoves.()
                        // print();
                      });
                    },
                    child: Center(
                      child: Text(
                        _getPieceSymbol(pawn.type, pawn.color),
                        style: const TextStyle(fontSize: 32),
                      ),
                    ),
                  ),
                );
              });
            }),
          ],
        );
      },
    );
  }
}
