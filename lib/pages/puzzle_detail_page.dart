

import 'package:chess_mobile/entities/pawn.utils.dart';
import 'package:chess_mobile/notifiers/chessboard.dart';
import 'package:chess_mobile/services/chess_remote.dart';
import 'package:chess_mobile/utils/game.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PuzzleDetailPage extends ConsumerStatefulWidget {

  GameType get gameType => GameType(mode: GameMode.PUZZLE);
  const PuzzleDetailPage({super.key});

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
      ref.read(chessboardNotifierProvider(widget.gameType).notifier).startOrLoadGame();
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Puzzle Detail'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Text(
              'Puzzle Detail Page',
              style: TextStyle(fontSize: 24),
            ),
            SizedBox(height: 20),
            Text(
              'Here will be the puzzle details and the board to solve it.',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}