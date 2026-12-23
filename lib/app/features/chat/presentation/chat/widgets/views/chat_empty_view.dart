import 'dart:math' as math;

import 'package:ads_mah_mobile/app/core/motion/app_settle_in.dart';
import 'package:ads_mah_mobile/app/features/chat/presentation/widgets/chat_texts.dart';
import 'package:flutter/material.dart';

/// Empty chat list: two speech bubbles drifting around each other, waiting for a first word.
class ChatEmptyView extends StatefulWidget {
  const ChatEmptyView({
    super.key,
  });

  @override
  State<ChatEmptyView> createState() => _ChatEmptyViewState();
}

class _ChatEmptyViewState extends State<ChatEmptyView> with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 5),
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final texts = ChatTexts.of(context);

    Widget bubble(double size, Color color, IconData icon, double phase) {
      return AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          final t = _controller.value * 2 * math.pi + phase;
          return Transform.translate(
            offset: Offset(math.cos(t) * 6, math.sin(t) * 8),
            child: child,
          );
        },
        child: Container(
          width: size,
          height: size * 0.8,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(size * 0.32),
          ),
          child: Icon(icon, color: Colors.white, size: size * 0.36),
        ),
      );
    }

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppSettleIn(
              child: SizedBox(
                width: 160,
                height: 120,
                child: Stack(
                  children: [
                    PositionedDirectional(top: 6, start: 8, child: bubble(84, scheme.primary, Icons.more_horiz_rounded, 0)),
                    PositionedDirectional(bottom: 4, end: 6, child: bubble(66, scheme.tertiary, Icons.waving_hand_rounded, math.pi)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 28),
            AppSettleIn(
              index: 2,
              child: Text(
                texts.emptyTitle,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: scheme.onSurface),
              ),
            ),
            const SizedBox(height: 8),
            AppSettleIn(
              index: 3,
              child: Text(
                texts.emptyBody,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, height: 1.6, color: scheme.onSurface.withValues(alpha: 0.55)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
