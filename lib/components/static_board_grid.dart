import 'package:flutter/material.dart';

class StaticBoardGrid extends StatelessWidget {
  final double squareSize;

  const StaticBoardGrid({required this.squareSize, super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: List.generate(64, (index) {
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
          )
        );
      })
    );
  }
}