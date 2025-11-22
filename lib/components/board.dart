import 'package:flutter/material.dart';

class ChessBoard extends StatelessWidget {
  const ChessBoard({super.key});

  @override
  Widget build(BuildContext context) {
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
