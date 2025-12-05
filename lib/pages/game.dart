
import 'dart:convert';

import 'package:chess_mobile/components/board_v2.dart';
import 'package:chess_mobile/components/game_over_popup.dart';
import 'package:chess_mobile/entities/pawn.utils.dart';
import 'package:chess_mobile/notifiers/chessboard.dart';
import 'package:chess_mobile/services/chess_remote.dart';
import 'package:chess_mobile/utils/game.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:chess_mobile/components/board.dart';
import 'package:http/http.dart' as http;

class Game extends ConsumerStatefulWidget {
  const Game({super.key, required this.gameType});

  final GameType gameType; // null for new game

  @override
  ConsumerState<Game> createState() => _GameState();
}

class _GameState extends ConsumerState<Game> {

  late final AbstractChessRemoteService chessRemoteService;

  @override
  initState() {
    super.initState();

    // Initialize game state (one call for each gameId)
    // Read the notifier ref.read(chessboardNotifierProvider(widget.gameId).notifier);
    //final chessboardNotifier = ref.read(chessboardNotifierProvider(widget.gameId).notifier); // NO need

    
    initGame();
  }

  /// Init a new game or load existing game
  initGame() async {
    /*if (widget.gameType.mode == GameMode.USER_VS_ONLINE_USER){
      chessRemoteService = ref.read(userVsOnlineUserRemoteServiceProvider);
      if (widget.gameType.gameId != null) {
        // Load existing game
        // To implement later
      } else {
        // New game
        print("Starting new USER_VS_ONLINE_USER game");
        // var board, gameId = await chessRemoteService.newGame();
        // Set gameId state
        
        
      }
    } else {
      // Other modes to implement later
    }*/
    // ref.read(chessboardNotifierProvider(widget.gameType).notifier).startOrLoadGame();
  }

  @override
  Widget build(BuildContext context) {

    var isLoading = ref.watch(chessboardNotifierProvider(widget.gameType).select((state) => state.isLoading));
    var gameId = ref.watch(chessboardNotifierProvider(widget.gameType).select((state) => state.gameType.gameId ?? "null"));
    var gameStatus = ref.watch(chessboardNotifierProvider(widget.gameType).select((state) => state.gameStatus));
    PawnColor? winner = ref.watch(chessboardNotifierProvider(widget.gameType).select((state) => state.winner));

    // Show game over popup when game ends
    if (gameStatus != GameStatus.ONGOING) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (context) => GameOverPopup(
            gameStatus: gameStatus,
            winner: winner,
            onViewBoard: () => Navigator.of(context).pop(),
            onEndGame: () {
              Navigator.of(context).pop();
              Navigator.of(context).pop();
            },
          ),
        );
      });
    }

    // 'read' instead of 'watch' to avoid rebuild loop
    var board = ref.read(chessboardNotifierProvider(widget.gameType).select((state) => state.board));
    if (board.isEmpty) {
      ref.read(chessboardNotifierProvider(widget.gameType).notifier).startOrLoadGame();
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text('Chessboard - ${gameId} - Status: ${gameStatus}'),
      ),
      // body: ChessBoard(gameType: widget.gameType),
      body: LayoutBuilder(
        builder: (context, constraints) {
          double boardSize = constraints.maxWidth < constraints.maxHeight
            ? constraints.maxWidth
            : constraints.maxHeight - 60; // safe margin for ipad
          return Center(
              child: (isLoading)
                ? const CircularProgressIndicator()
                : SizedBox(
                    width: boardSize,
                    height: boardSize - 0,
                    // child: ChessBoard(gameType: widget.gameType),
                    child: ChessboardV2(gameType: widget.gameType),
                  ),
            );
        },
      ),
    );
  }
}