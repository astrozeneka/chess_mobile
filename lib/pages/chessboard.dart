
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class Chessboard extends ConsumerStatefulWidget {
  const Chessboard({super.key});

  @override
  ConsumerState<Chessboard> createState() => _ChessboardState();
}

class _ChessboardState extends ConsumerState<Chessboard> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Chessboard'),
      ),
      body: const Center(
        child: Text('Chessboard Page'),
      ),
    );
  }
}