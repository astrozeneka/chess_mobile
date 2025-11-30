import 'package:chess_mobile/entities/move.dart';
import 'package:chess_mobile/notifiers/chessboard.dart';
import 'package:chess_mobile/entities/pawn.dart';
import 'package:chess_mobile/entities/pawn.utils.dart';
import 'package:chess_mobile/utils/game.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ChessBoard extends ConsumerStatefulWidget {
  const ChessBoard({super.key, required this.gameType});
  final GameType gameType; // null for new game
  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _ChessBoardState();
}

class _ChessBoardState extends ConsumerState<ChessBoard>
    with TickerProviderStateMixin {
  Pawn? activePawn;
  Map<(int, int), bool> highlightedSquares = {};
  late AnimationController _animationController;
  (int, int)? animatingFromPos;
  (int, int)? animatingToPos;
  Pawn? animatingPawn;
  Move? animatingMove;
  bool isLocalMove = false;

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
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _animationController.addStatusListener((status) {
      if (status == AnimationStatus.completed && isLocalMove) {
        _executeMove();
      }
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref
          .read(chessboardNotifierProvider(widget.gameType).notifier)
          .registerAnimationCallback(_animateRemoteMove);
    });
  }

  @override
  void dispose() {
    ref
        .read(chessboardNotifierProvider(widget.gameType).notifier)
        .unregisterAnimationCallback();
    _animationController.dispose();
    super.dispose();
  }

  void _startMoveAnimation(Pawn pawn, Move move) {
    setState(() {
      highlightedSquares = {};
      animatingPawn = pawn;
      animatingMove = move;
      animatingFromPos = move.from;
      animatingToPos = move.to;
      isLocalMove = true;
    });
    _animationController.forward(from: 0.0);
  }

  void handleSquareTap(int row, int col) {
    /*Pawn? tappedPawn = ref
      .read(chessboardNotifierProvider(widget.gameType)
      .select((state) => state.board))[row][col];
    if (tappedPawn != null && tappedPawn.color == activePawn?.color) {
      handlePawnTap(tappedPawn, (row, col));
      return;
    }*/

    Move move = activePawn!.possibleMoves.firstWhere((m) => m.to == (row, col));
    _startMoveAnimation(activePawn!, move);
  }

  void handlePawnTap(Pawn pawn, (int, int) tapPosition) {
    // In case another capture, tapping a pawn can trigger the move
    if (activePawn != null){
      Pawn targetPawn = ref
        .read(chessboardNotifierProvider(widget.gameType)
        .select((state) => state.board))[tapPosition.$1][tapPosition.$2]!;
      
      if (targetPawn.color != activePawn!.color){
        Move? move = activePawn!.possibleMoves.firstWhere(
          (m) => m.to == tapPosition
        );
        if (move != null) handleSquareTap(tapPosition.$1, tapPosition.$2);
        return;
      }
    }
    // If the enemy's pawn has been triggered
    PawnColor? currentPlayerColor = ref
      .read(chessboardNotifierProvider(widget.gameType)
      .select((state) => state.currentPlayer));
    if (pawn.color != currentPlayerColor) {
      return;
    }
    // Show possible moves
    setState(() {
      highlightedSquares = {
        for (final move in pawn.possibleMoves)
          move.to: move.isCapture,
      };
      activePawn = pawn;
    });
  }

  /// Animate a remote piece move asynchronously
  Future<void> _animateRemoteMove(Pawn pawn, Move move) async {
    setState(() {
      highlightedSquares = {};
      animatingPawn = pawn;
      animatingMove = move;
      animatingFromPos = move.from;
      animatingToPos = move.to;
      isLocalMove = false;
    });

    await _animationController.forward(from: 0.0);

    setState(() {
      animatingPawn = null;
      animatingMove = null;
      animatingFromPos = null;
      animatingToPos = null;
      isLocalMove = false;
    });
  }

  Future<void> _executeMove() async {
    if (animatingPawn == null || animatingMove == null) return;
    ref
      .read(chessboardNotifierProvider(widget.gameType).notifier)
      .makeMove(animatingPawn!, animatingMove!);
    setState(() {
      activePawn = null;
      animatingPawn = null;
      animatingMove = null;
      animatingFromPos = null;
      animatingToPos = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Here we are, how to design the new game logic vs. existing game logic?
    final List<List<Pawn?>> board = ref.watch(
      chessboardNotifierProvider(
        widget.gameType,
      ).select((state) => state.board),
    );
    // a loading state can be used for better UX (do later)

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
            // Board grid - using Positioned widgets instead of GridView to prevent scrolling
            ...List.generate(64, (index) {
              int row = index ~/ 8;
              int col = index % 8;
              bool isLight = (row + col) % 2 == 0;

              return Positioned(
                left: col * squareSize,
                top: row * squareSize,
                width: squareSize,
                height: squareSize,
                child: Container(
                  color: isLight ? Colors.grey[100] : Colors.grey[700],
                ),
              );
            }),
            // Highlight layer
            ...highlightedSquares.entries.map((entry) {
              final (row, col) = entry.key;
              final isCapture = entry.value;
              return Positioned(
                left: col * squareSize,
                top: row * squareSize,
                width: squareSize,
                height: squareSize,
                child: GestureDetector(
                  onTap: () => handleSquareTap(row, col),
                  child: Container(
                    color: isCapture
                        ? Colors.red.withAlpha(100)
                        : Colors.green.withAlpha(100),
                  ),
                ),
              );
            }),
            // Render pieces from board
            ...board.asMap().entries.expand((rowEntry) {
              int row = rowEntry.key;
              List<Pawn?> rowPawns = rowEntry.value;
              return rowPawns.asMap().entries.map((colEntry) {
                int col = colEntry.key;
                final pawn = colEntry.value;

                if (pawn == null) return const SizedBox.shrink();

                final isAnimating = animatingFromPos == (row, col);

                if (isAnimating) { // TODO: make an array instead of an individual like this
                  return AnimatedBuilder(
                    animation: _animationController,
                    builder: (context, child) {
                      final fromRow = animatingFromPos!.$1;
                      final fromCol = animatingFromPos!.$2;
                      final toRow = animatingToPos!.$1;
                      final toCol = animatingToPos!.$2;

                      final progress = _animationController.value;
                      final animatedLeft =
                          (fromCol + (toCol - fromCol) * progress) * squareSize;
                      final animatedTop =
                          (fromRow + (toRow - fromRow) * progress) * squareSize;

                      return Positioned(
                        left: animatedLeft,
                        top: animatedTop,
                        width: squareSize,
                        height: squareSize,
                        child: Center(
                          child: Text(
                            _getPieceSymbol(pawn.type, pawn.color),
                            style: const TextStyle(fontSize: 32),
                          ),
                        ),
                      );
                    },
                  );
                }

                return Positioned(
                  left: col * squareSize,
                  top: row * squareSize,
                  width: squareSize,
                  height: squareSize,
                  child: GestureDetector(
                    onTap: () => handlePawnTap(pawn, (row, col)),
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
          ),
        );
      },
    );
  }
}
