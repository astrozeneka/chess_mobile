import 'package:flutter/material.dart';

class ChessBoard extends StatelessWidget {
  const ChessBoard({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 8,
      ),
      itemCount: 64,
      itemBuilder: (context, index) {
        int row = index ~/ 8;
        int col = index % 8;

        // Alternate colors for chess board pattern
        bool isLight = (row + col) % 2 == 0;

        return Container(
          color: isLight ? Colors.grey[100] : Colors.grey[700],
          child: Center(
            child: Text(
              '',
              style: TextStyle(
                fontSize: 24,
                color: isLight ? Colors.black : Colors.white,
              ),
            ),
          ),
        );
      },
    );
  }
}
