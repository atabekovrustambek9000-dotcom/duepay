// ignore_for_file: unnecessary_underscores

import 'package:flutter/material.dart';

import '../controller/order_details_controller.dart';

class AnimatedStepDot extends StatefulWidget {
  final OrderStepStatus status;

  const AnimatedStepDot({super.key, required this.status});

  @override
  State<AnimatedStepDot> createState() => AnimatedStepDotState();
}

class AnimatedStepDotState extends State<AnimatedStepDot>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    );

    if (widget.status == OrderStepStatus.current) {
      _controller.repeat(reverse: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = widget.status == OrderStepStatus.completed
        ? Colors.green
        : widget.status == OrderStepStatus.current
            ? Colors.green
            : Colors.grey;

    return AnimatedBuilder(
      animation: _controller,
      builder: (_, __) {
        final scale = widget.status == OrderStepStatus.current
            ? 1 + (_controller.value * 0.3)
            : 1.0;

        return Transform.scale(
          scale: scale,
          child: Container(
            width: 14,
            height: 14,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
