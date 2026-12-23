import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Three dots that breathe one after another: they swell, brighten and rise a little,
/// like a slow exhale rather than a bounce.
class ChatTypingDotsWidget extends StatefulWidget {
  final Color color;
  final double dotSize;
  final double spacing;

  const ChatTypingDotsWidget({
    super.key,
    required this.color,
    this.dotSize = 7,
    this.spacing = 5,
  });

  @override
  State<ChatTypingDotsWidget> createState() => _ChatTypingDotsWidgetState();
}

class _ChatTypingDotsWidgetState extends State<ChatTypingDotsWidget> with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1350),
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(3, (i) {
            // Each dot breathes on its own phase of a sine wave
            final phase = (_controller.value - i * 0.18) * 2 * math.pi;
            final b = (math.sin(phase) + 1) / 2;
            final eased = Curves.easeInOut.transform(b);
            return Padding(
              padding: EdgeInsetsDirectional.only(start: i == 0 ? 0 : widget.spacing),
              child: Transform.translate(
                offset: Offset(0, -2.2 * eased),
                child: Transform.scale(
                  scale: 0.72 + 0.28 * eased,
                  child: Container(
                    width: widget.dotSize,
                    height: widget.dotSize,
                    decoration: BoxDecoration(
                      color: widget.color.withValues(alpha: 0.32 + 0.6 * eased),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ),
            );
          }),
        );
      },
    );
  }
}
