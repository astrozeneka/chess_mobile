


import 'dart:async';
import 'package:chess_mobile/entities/pawn.utils.dart';
import 'package:collection/collection.dart';
import 'package:chess_mobile/components/chess_piece.dart';
import 'package:chess_mobile/components/promotion_dialog.dart';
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
  final Completer<void> completer = Completer<void>();
  
  _AnimationState({
    required this.pawn,
    required this.move
  });

  void statusListener(AnimationStatus status){
    if (status == AnimationStatus.completed) {
      print("Animation completed"); // To remove later
      completer.complete();
    }
  }
}

class _ChessboardV2State extends ConsumerState<ChessboardV2>
    with SingleTickerProviderStateMixin {

  Pawn? activePawn;
  Map<(int, int), HighlightedSquare> highlightedSquares = {};
  List<List<Pawn?>> boardSnapshot = [];

  late AnimationController _pieceMoveAnimationController;
  List<_AnimationState> animations = [];

  Future<void> handleTap(int row, int col) async {

    // Check if it is a promotion
    // Check if tapping on highlighted square and is a move
    if (highlightedSquares.containsKey((row, col)) && activePawn != null && highlightedSquares[(row, col)]!.moves.isNotEmpty) {
      // If multiple moves (i.e. promotion)
      Move? selectedMove;
      if (highlightedSquares[(row, col)]!.moves.length > 1){
        // Multiple moves available (i.e. promotion)
        print("Promotion dialog to be shown");
        selectedMove = await PromotionDialog.show(
          context,
          highlightedSquares[(row, col)]!.moves,
          activePawn!.color,
        );
        if (selectedMove == null) return; // User cancelled
      } else {
        selectedMove = highlightedSquares[(row, col)]!.moves.first;
      }

      Move move = selectedMove;
      Pawn pawn = activePawn!;

      // The code below needs to be wrapped in a method to handle both (local and remote) moves
      // For better system designs, avoid using isLocalMove predicate
      List<_AnimationState> pawnAnimations = [_AnimationState(
        pawn: pawn,
        move: move
      )];
      Move? castleRookMove;
      if (move.isCastle){ // For castling, additional move (the rook) animation is added
        int rookFromX = move.to.$2 == 6 ? 7 : 0;
        int rookToX = move.to.$2 == 6 ? 5 : 3;
        Pawn rookPawn = boardSnapshot[move.from.$1][rookFromX]!;
        castleRookMove = Move(
          from: (move.from.$1, rookFromX),
          to: (move.from.$1, rookToX),
          isCapture: false, // useless
          isCastle: false, // useless
          isEnPassant: false, // useless
          isPromotion: false, // useless
          isCheck: false, // useless
        );
        pawnAnimations.add(_AnimationState(
          pawn: rookPawn,
          move: castleRookMove!
        ));
      }
      setState(() {
        highlightedSquares = {};
        activePawn = null;
        animations.addAll(pawnAnimations);
      });
      _pieceMoveAnimationController.forward(from: 0.0);
      // _pieceMoveAnimationController.repeat(reverse: true); // ping-pong effect

      // In case of a capture, remove the target piece immediatly from the snapshot
      if (move.isCapture) {
        if (move.isEnPassant) {
          boardSnapshot[move.from.$1][move.to.$2] = null;
        } else {
          boardSnapshot[move.to.$1][move.to.$2] = null;
        }
      }


      // Trigger the backend logic
      Future<void> moveFuture = ref
          .read(chessboardNotifierProvider(widget.gameType).notifier)
          .makeMove(pawn, move);

      // Wait for all animations + backend logic completion
      await Future.wait([
        moveFuture,
        ...pawnAnimations.map((animation) => animation.completer.future)
      ]);

      
      List<((int, int), HighlightedSquare)> kingThreats = _highlightedThreats();
      setState(() {
        // Clean up animations
        animations.removeWhere((a) => a.move == move && a.pawn == pawn);
        if (castleRookMove != null){
          animations.removeWhere((a) => a.move == castleRookMove);
        }
        // Add threat highlights (if any)
        highlightedSquares.addEntries(kingThreats.asMap().entries.map((entry) {
          return MapEntry(entry.value.$1, entry.value.$2);
        }));
      });

    } else { 
      // This is not a highlighted square, forcibly a pawn tap
      Pawn pawn = ref
          .read(chessboardNotifierProvider(widget.gameType))
          .board[row][col]!; ///// Unhandled Exception: Null check operator used on a null value
      print("");
      setState(() {
        // Remove all items from highlightedSquares unless it's a threat
        highlightedSquares.removeWhere((key, value) => value.type != HighlightedSquareType.THREAT);

        // Add new highlighted squares
        final grouped = pawn.possibleMoves.groupListsBy((move) => move.to);
        grouped.forEach((to, moves) {
          highlightedSquares[to] = HighlightedSquare(
            type: moves.first.isCapture ? HighlightedSquareType.CAPTURE : HighlightedSquareType.MOVE,
            moves: moves
          );
        });
        activePawn = pawn;
      });
    }
  }

  List<((int, int), HighlightedSquare)> _highlightedThreats(){
    // For performance, it is important to not move the state inside utilities
    List<((int, int), HighlightedSquare)> output = [];
    List<(int, int)>? kingThreats = ref
      .read(chessboardNotifierProvider(widget.gameType).select((state) => state.kingThreats));
    if (kingThreats != null){
      kingThreats.forEach(((int, int) pos) {
        output.add((pos, HighlightedSquare(
          type: HighlightedSquareType.THREAT
        )));
      });
    }

    // If there is any, also append the king position (to improve visibility)
    // The code below needs to be optimized (depending on futur extension of the code)
    if (kingThreats!.isNotEmpty){
      PawnColor threatColor = ref // Need to retrieve fresh data
        .read(chessboardNotifierProvider(widget.gameType).select(
          (state) => state.board[kingThreats[0].$1][kingThreats[0].$2])
        )!.color;
      PawnColor kingColor = threatColor == PawnColor.WHITE ? PawnColor.BLACK : PawnColor.WHITE;
      /*PawnColor? currentPlayer = ref
        .read(chessboardNotifierProvider(widget.gameType).select((state) => state.currentPlayer));*/
      // Find the king position
      List<List<Pawn?>> board = ref
        .read(chessboardNotifierProvider(widget.gameType).select((state) => state.board));
      for (var i = 0; i < board.length; i++) {
        for (var j = 0; j < board[i].length; j++) {
          final pawn = board[i][j];
          if (pawn != null && pawn.type == PawnType.KING && pawn.color == kingColor){
            output.add(((i, j), HighlightedSquare(
              type: HighlightedSquareType.THREAT
            )));
          }
        }
      }
    }
    return output;
  }

  Future<void> _animateRemoteMove(Pawn pawn, Move move) async {
    // This will be used to animate a remote piece move
    print("Animate remote move: ${pawn.type} from ${move.from} to ${move.to}");

    // Update state here
    List<_AnimationState> pawnAnimations = [_AnimationState(
      pawn: pawn,
      move: move
    )];
    Move? castleRookMove;
    if (move.isCastle){ // For castling, additional move (the rook) animation is added
      int rookFromX = move.to.$2 == 6 ? 7 : 0;
      int rookToX = move.to.$2 == 6 ? 5 : 3;
      Pawn rookPawn = boardSnapshot[move.from.$1][rookFromX]!;
      castleRookMove = Move(
        from: (move.from.$1, rookFromX),
        to: (move.from.$1, rookToX),
        isCapture: false, // useless
        isCastle: false, // useless
        isEnPassant: false, // useless
        isPromotion: false, // useless
        isCheck: false, // useless
      );
      pawnAnimations.add(_AnimationState(
        pawn: rookPawn,
        move: castleRookMove
      ));
    }
    setState(() {
      highlightedSquares = {};
      activePawn = null;
      animations.addAll(pawnAnimations);
    });
    _pieceMoveAnimationController.forward(from: 0.0);

    // Future handler // Delete animation states if completed (todo later)
    await Future.wait([
      ...pawnAnimations.map((animation) => animation.completer.future)
    ]);

    List<((int, int), HighlightedSquare)> kingThreats = _highlightedThreats();
    setState(() {
      // Clean up animations
      animations.removeWhere((a) => a.move == move && a.pawn == pawn);
      if (castleRookMove != null){
        animations.removeWhere((a) => a.move == castleRookMove);
      }
      print("");
      // Add threat highlights (if any)
      highlightedSquares.addEntries(kingThreats.asMap().entries.map((entry) {
        return MapEntry(entry.value.$1, entry.value.$2);
      }));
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
    _pieceMoveAnimationController.addStatusListener((status) {
      if (status == AnimationStatus.completed && animations.isNotEmpty) {
        // Forward completed (no need to update state)
        animations.forEach((animation) {
          animation.statusListener.call(status);
        });
      }
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref
          .read(chessboardNotifierProvider(widget.gameType).notifier)
          .registerAnimationCallback(_animateRemoteMove);
    });
  }

  @override
  Widget build(BuildContext context) {
    bool isAnimating = animations.isNotEmpty;
    // Load the board
    final List<List<Pawn?>> board = isAnimating ?
      boardSnapshot :
      ref
          .watch(chessboardNotifierProvider(widget.gameType).select((state) => state.board));
    boardSnapshot = board;
    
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