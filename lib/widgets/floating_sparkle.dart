import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// The AI sparkle icon, gently bobbing up and down.
class FloatingSparkle extends StatefulWidget {
  const FloatingSparkle({
    super.key,
    this.size = 20,
    this.color = AppColors.textPrimary,
  });

  final double size;
  final Color color;

  @override
  State<FloatingSparkle> createState() => _FloatingSparkleState();
}

class _FloatingSparkleState extends State<FloatingSparkle>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      child: Icon(Icons.auto_awesome, size: widget.size, color: widget.color),
      builder: (context, child) {
        final t = Curves.easeInOut.transform(_controller.value);
        return Transform.translate(
          offset: Offset(0, -3 * t),
          child: Transform.rotate(angle: 0.08 * t, child: child),
        );
      },
    );
  }
}
