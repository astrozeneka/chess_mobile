
import 'package:chess_mobile/components/animation_tutorial.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AnimationPage extends ConsumerStatefulWidget {
  const AnimationPage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _AnimationPageState();
}

class _AnimationPageState extends ConsumerState<AnimationPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Animation Page'),
      ),
      body: const Center(
        child: AnimationTutorial()
      ),
    );
  }
}