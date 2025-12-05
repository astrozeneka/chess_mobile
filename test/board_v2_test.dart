import 'package:chess_mobile/components/board_v2.dart';
import 'package:chess_mobile/entities/move.dart';
import 'package:chess_mobile/entities/pawn.dart';
import 'package:chess_mobile/entities/pawn.utils.dart';
import 'package:chess_mobile/notifiers/chessboard.dart';
import 'package:chess_mobile/utils/game.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('handleTap triggers when tapping on a piece', (WidgetTester tester) async {
    // Test a single pawn on A7
    Pawn A7Pawn = const Pawn(
      type: PawnType.PAWN,
      color: PawnColor.WHITE,
      possibleMoves: [
        Move(from: (1, 0), to: (2, 0), isCapture: false, isCastle: false, isEnPassant: false, isPromotion: false, isCheck: false),
        Move(from: (1, 0), to: (3, 0), isCapture: false, isCastle: false, isEnPassant: false, isPromotion: false, isCheck: false),
      ],
    );
    // Create a simple board with one pawn
    final testBoard = List.generate(
      8,
      (row) => List<Pawn?>.generate(
        8,
        (col) {
          if (row == 1 && col == 0) {
            return A7Pawn;
          }
          return null;
        },
      ),
    );

    final gameType = GameType(mode: GameMode.USER_VS_ONLINE_USER);

    // Create a provider container with overrides
    final container = ProviderContainer(
      overrides: [
        chessboardNotifierProvider(gameType).overrideWith(() {
          // testBoard can be provided here (but in the real implementation, the notifier would fetch from server)
          final notifier = TestChessboardNotifier(gameType, testBoard);
          return notifier;
        }),
      ],
    );

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          home: Scaffold(
            body: ChessboardV2(gameType: gameType),
          ),
        ),
      ),
    );

    await tester.pumpAndSettle();

    // Find and tap on the chess piece
    final chessPiece = find.byType(GestureDetector).first;

    // Tap on the piece - this should trigger handleTap
    await tester.tap(chessPiece);
    // await tester.pump();
    await tester.pumpAndSettle();

    // Two highlighted squares should appear for the pawn's possible moves
    // namely highlight_2_0 and highlight_3_0
    final highlightSquare1 = find.byKey(const ValueKey('highlight_2_0'));;
    final highlightSquare2 = find.byKey(const ValueKey('highlight_3_0'));
    expect(highlightSquare1, findsOneWidget);
    expect(highlightSquare2, findsOneWidget);
    

    

    // Test passes if no errors occur
    // When you implement handleTap logic, you can verify visual changes
    // e.g., highlighted squares, piece selection indicators, etc.
    
  });
}

// Test notifier that provides a pre-built board state
class TestChessboardNotifier extends ChessboardNotifier {
  final List<List<Pawn?>> testBoard;

  TestChessboardNotifier(GameType gameType, this.testBoard) : super(gameType);

  @override
  ChessboardState build() {
    return ChessboardState(
      gameType: gameType,
      board: testBoard,
      isLoading: false,
      currentPlayer: PawnColor.WHITE,
    );
  }
}
