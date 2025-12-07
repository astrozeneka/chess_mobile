

import 'package:chess_mobile/components/board_v2.dart';
import 'package:chess_mobile/entities/pawn.utils.dart';
import 'package:chess_mobile/notifiers/chessboard.dart';
import 'package:chess_mobile/services/chess_puzzle.dart';
import 'package:chess_mobile/services/chess_remote.dart';
import 'package:chess_mobile/utils/game.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PuzzleDetailPage extends ConsumerStatefulWidget {

  final GameType gameType; // Important that is is keeps value constant all along page lifecycle

  const PuzzleDetailPage({super.key, required this.gameType});

  @override
  ConsumerState<PuzzleDetailPage> createState() => _PuzzleDetailPageState();
}

class _PuzzleDetailPageState extends ConsumerState<PuzzleDetailPage> {

  late final AbstractChessRemoteService chessRemoteService;

  @override
  Widget build(BuildContext context) {
    var isLoading = ref.watch(chessboardNotifierProvider(widget.gameType).select((state) => state.isLoading));
    var gameId = ref.watch(chessboardNotifierProvider(widget.gameType).select((state) => state.gameType.gameId ?? "null"));
    var gameStatus = ref.watch(chessboardNotifierProvider(widget.gameType).select((state) => state.gameStatus));
    PawnColor? winner = ref.watch(chessboardNotifierProvider(widget.gameType).select((state) => state.winner));

    // Additional popup to be added here
    

    // Starting the game
    var board = ref.read(chessboardNotifierProvider(widget.gameType).select((state) => state.board));
    if (board.isEmpty) {
      ref.read(chessboardNotifierProvider(widget.gameType).notifier).startOrLoadGame()
        .then ((_) {
          // Game started or loaded, then trigger the initial

          // The code below can also be triggered after a dialog box when the user is ready
          ChessPuzzleService puzzleService = ref.read(chessRemoteServiceProvider(widget.gameType)) as ChessPuzzleService;
          puzzleService.letOpponentPlay();
        });
      // read chessRemoteServiceProvider
      // to have ChessPuzzleService instance
      (ref.read(chessRemoteServiceProvider(widget.gameType)) as ChessPuzzleService)
      .onPuzzleCompleted = () {
        // Show dialog
        showDialog(
          context: context,
          builder: (context) {
            return AlertDialog(
              title: const Text("Puzzle Completed"),
              content: const Text("Congratulations! You have completed the puzzle."),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop(); // Close dialog
                    Navigator.of(context).pop(); // Go back to previous page
                  },
                  child: const Text("OK"),
                ),
              ],
            );
          },
        );
      };

      // When incorrect move is made
      (ref.read(chessRemoteServiceProvider(widget.gameType)) as ChessPuzzleService)
      .onIncorrectMove = (String? hint) {
        String hintText = (hint != null) ? "\nHint: $hint" : "";
        // Show dialog
        showDialog(
          context: context,
          builder: (context) {
            return AlertDialog(
              title: const Text("Incorrect Move"),
              content: Text("That move is not correct. Please try again. $hintText"),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop(); // Close dialog
                    // Call recoverBoard to reset the board state
                    (ref.read(chessRemoteServiceProvider(widget.gameType)) as ChessPuzzleService)
                    .recoverBoard();
                  },
                  child: const Text("OK"),
                ),
              ],
            );
          },
        );
      };
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('Puzzle - ${gameId} - Status: ${gameStatus}'),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          double boardSize = constraints.maxWidth < constraints.maxHeight
              ? constraints.maxWidth
              : constraints.maxHeight;
          return Center(
            child: isLoading
                ? const CircularProgressIndicator()
                : SizedBox(
                    width: boardSize,
                    height: boardSize,
                    child: ChessboardV2(gameType: widget.gameType)
                )
          );
        }
      )
    );
  }
}