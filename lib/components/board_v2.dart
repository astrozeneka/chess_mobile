


import 'package:chess_mobile/components/chess_piece.dart';
import 'package:chess_mobile/components/static_board_grid.dart';
import 'package:chess_mobile/entities/pawn.dart';
import 'package:chess_mobile/notifiers/chessboard.dart';
import 'package:chess_mobile/utils/game.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ChessboardV2 extends ConsumerStatefulWidget {
  final GameType gameType;
  
  const ChessboardV2({super.key, required this.gameType});

  @override
  _ChessboardV2State createState() => _ChessboardV2State();
}

class _ChessboardV2State extends ConsumerState<ChessboardV2>
    with SingleTickerProviderStateMixin {
  late AnimationController _pieceMoveAnimationController;
  late Animation<double> _pieceMoveAnimation;

  
  Future<void> tap() async {
    // The master handler for tap
    // Testing will be done at this level

  }

  @override
  void initState() {
    super.initState();
    // Animation to do later

    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref
          .read(chessboardNotifierProvider(widget.gameType).notifier);
          // .registerAnimationCallback(_animateRemoteMove);
    });
  }

  @override
  Widget build(BuildContext context) {
    // Load the board
    final List<List<Pawn?>> board = ref.watch(
      chessboardNotifierProvider(
        widget.gameType,
      ).select((state) => state.board),
    );
    
    return LayoutBuilder(
      builder: (context, constraints) {
        double boardWidth = constraints.maxWidth;
        double boardHeight = constraints.maxHeight;
        double squareSize = boardWidth / 8;

        return SizedBox(
          width: boardWidth,
          height: boardHeight,
          child: Stack(
            children: [
              // Board grid
              StaticBoardGrid(squareSize: squareSize),
              // Highlighted squares : TODO later
              // Pieces
              ...board.asMap().entries.expand((rowEntry) {
                int row = rowEntry.key;
                List<Pawn?> rowPawns = rowEntry.value;
                return rowPawns.asMap().entries.map((colEntry) {
                  int col = colEntry.key;
                  final Pawn? pawn = colEntry.value;

                  if (pawn == null) return const SizedBox.shrink();

                  // TODO later, fetch the animation position if any
                  final animatingState = null;

                  if (animatingState == null){
                    // Non-moving piece
                    return Positioned(
                      left: col * squareSize,
                      top: row * squareSize,
                      width: squareSize,
                      height: squareSize,
                      child: GestureDetector(
                        onTap: () {
                          // Handle tap on piece
                          tap();
                        },
                        child: ChessPiece(
                          type: pawn.type,
                          color: pawn.color
                        ),
                      ),
                    );
                  } else {
                    // Moving piece - to implement later
                    return const SizedBox.shrink();
                  }
                });
              })
              // Animations
            ],
          ),
        );
      },
    );
  }
}