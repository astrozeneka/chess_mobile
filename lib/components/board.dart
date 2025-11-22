import 'package:chess_mobile/notifiers/chessboard.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ChessBoard extends ConsumerStatefulWidget {
  const ChessBoard({super.key, required this.gameId});
  final String gameId;
  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _ChessBoardState();
}

class _ChessBoardState extends ConsumerState<ChessBoard> {

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final chessboardNotifier = ref.watch(chessboardNotifierProvider(widget.gameId).notifier);
    final board = ref.watch(chessboardNotifierProvider(widget.gameId).select((state) => state.board));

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
            // Pawn at B1 (col 1, row 7)
            Positioned(
              left: 1 * squareSize,
              top: 7 * squareSize,
              width: squareSize,
              height: squareSize,
              child: const Center(
                child: Text(
                  '♟',
                  style: TextStyle(fontSize: 32, color: Colors.white),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
