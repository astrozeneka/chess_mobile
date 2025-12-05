


import 'package:chess_mobile/components/chess_piece.dart';
import 'package:chess_mobile/components/static_board_grid.dart';
import 'package:chess_mobile/entities/move.dart';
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

enum HighlightedSquareType {
  MOVE,
  CAPTURE,
  THREAT
}

class HighlightedSquare {
  late final HighlightedSquareType type;
  // an empty moves indicates that it's just highlighted, i.e. threat
  late final List<Move> moves;
  HighlightedSquare({required this.type, this.moves = const []});
}

class _AnimationState {
  final Pawn pawn;
  final Move move;
  
  _AnimationState({
    required this.pawn,
    required this.move,
  });
}

class _ChessboardV2State extends ConsumerState<ChessboardV2>
    with SingleTickerProviderStateMixin {

  Pawn? activePawn;
  Map<(int, int), HighlightedSquare> highlightedSquares = {};

  late AnimationController _pieceMoveAnimationController;
  List<_AnimationState> animations = [];

  Future<void> handleTap(int row, int col) async {

    // Check if tapping on highlighted square and is a move
    if (highlightedSquares.containsKey((row, col)) && activePawn != null && highlightedSquares[(row, col)]!.moves.isNotEmpty) {
      Move move = highlightedSquares[(row, col)]!.moves.first;
      Pawn pawn = activePawn!;
      // Execute the move via notifier
      /*await ref
          .read(chessboardNotifierProvider(widget.gameType).notifier)
          .makeMove(pawn, move);*/
      // try/catch needs to be added to handle error (connection errors etc.)
      // TO implement later
      // Launch animation simultaneously
      // The code below needs to be wrapped in a method to handle both (local and remote) moves
      setState(() {
        highlightedSquares = {};
        activePawn = null;
        animations.add(_AnimationState(
          pawn: pawn,
          move: move,
          // For better system designs, avoid using isLocalMove predicate
        ));
      });
      _pieceMoveAnimationController.forward(from: 0.0);
      // _pieceMoveAnimationController.repeat(reverse: true); // ping-pong effect
    }
    // The master handler for tap
    // Testing will be done at this level
    // TODO handle logic to make sure the pawns exists
    Pawn pawn = ref
        .read(chessboardNotifierProvider(widget.gameType))
        .board[row][col]!;
    setState(() {
      highlightedSquares = {
        for (final move in pawn.possibleMoves)
          move.to: HighlightedSquare(
            type: move.isCapture ? HighlightedSquareType.CAPTURE : HighlightedSquareType.MOVE,
            moves: [move], // Sometimes, there is multiple moves, i.e. promotion
          )
      };
      activePawn = pawn;
    });
  }

  @override
  void initState() {
    super.initState();

    // Configure animations
    _pieceMoveAnimationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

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
              ...highlightedSquares.entries.map((entry) {
                final position = entry.key;
                final HighlightedSquare highlight = entry.value;
                return Positioned(
                  key: ValueKey('highlight_${position.$1}_${position.$2}'),
                  left: position.$2 * squareSize,
                  top: position.$1 * squareSize,
                  width: squareSize,
                  height: squareSize,
                  child: GestureDetector(
                    // Polymorphism is quite important in system designs
                    onTap: () => handleTap(position.$1, position.$2),
                    child: Container(
                      color: switch (highlight.type) {
                        HighlightedSquareType.MOVE => Colors.green.withAlpha(100),
                        HighlightedSquareType.CAPTURE => Colors.red.withAlpha(100),
                        HighlightedSquareType.THREAT => Colors.purple.withAlpha(100),
                      },
                    ),
                  )
                );
              }),
              // Pieces
              ...board.asMap().entries.expand((rowEntry) {
                int row = rowEntry.key;
                List<Pawn?> rowPawns = rowEntry.value;
                return rowPawns.asMap().entries.map((colEntry) {
                  int col = colEntry.key;
                  final Pawn? pawn = colEntry.value;

                  if (pawn == null) return const SizedBox.shrink();

                  // TODO later, fetch the animation position if any
                  final animatingState = animations.where((a) => a.move.from == (row, col)).firstOrNull;

                  if (animatingState == null){
                    // Non-moving piece
                    return Positioned(
                      left: col * squareSize,
                      top: row * squareSize,
                      width: squareSize,
                      height: squareSize,
                      child: GestureDetector(
                        // Polymorphism is quite important in system designs
                        onTap:() => handleTap(row, col),
                        child: ChessPiece(
                          type: pawn.type,
                          color: pawn.color
                        ),
                      ),
                    );
                  } else {
                    return AnimatedBuilder(
                      animation: _pieceMoveAnimationController,
                      builder: (context, child) {
                        final fromRow = animatingState.move.from.$1;
                        final fromCol = animatingState.move.from.$2;
                        final toRow = animatingState.move.to.$1;
                        final toCol = animatingState.move.to.$2;

                        final progress = _pieceMoveAnimationController.value;
                        final animatedLeft = (fromCol + (toCol - fromCol) * progress) * squareSize;
                        final animatedTop = (fromRow + (toRow - fromRow) * progress) * squareSize;

                        return Positioned(
                          left: animatedLeft,
                          top: animatedTop,
                          width: squareSize,
                          height: squareSize,
                          child: Center(
                            child: ChessPiece(
                              type: animatingState.pawn.type,
                              color: animatingState.pawn.color,
                            ),
                          ),
                        );
                      }
                    );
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