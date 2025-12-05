
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AnimationTutorial extends ConsumerStatefulWidget {
  const AnimationTutorial({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _AnimationTutorialState();
}

class _AnimationTutorialState extends ConsumerState<AnimationTutorial> 
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  
  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this
    );
    _animation = Tween<double>(begin: 0, end: 150).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOut
      ),
    );
    _controller.repeat(reverse: true);
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Container(
          width: _animation.value,
          height: _animation.value,
          decoration: BoxDecoration(
            color: Colors.blue,
            shape: BoxShape.circle,
          ),
        );
      }
    );
  }
}