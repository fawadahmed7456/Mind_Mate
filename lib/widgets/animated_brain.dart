import 'package:flutter/material.dart';

class AnimatedBrain extends StatefulWidget {
  const AnimatedBrain({super.key});

  @override
  _AnimatedBrainState createState() => _AnimatedBrainState();
}

class _AnimatedBrainState extends State<AnimatedBrain>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
    _animation = Tween<double>(
      begin: 1.0,
      end: 1.1,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _animation,
      child: const Icon(
        Icons.psychology, // Brain-like icon in Flutter
        size: 100,
        color: Colors.deepPurple,
      ),
    );
  }
}
