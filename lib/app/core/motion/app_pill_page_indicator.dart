import 'package:flutter/material.dart';

/// Page indicator made of small pills that morph with the finger.
///
/// It reads the live page value, not the settled index, so while a page is dragged the current
/// pill shrinks back into a dot and the next one stretches into a pill in proportion to the drag.
class AppPillPageIndicator extends StatelessWidget {
  final PageController controller;
  final int count;
  final Color? activeColor;
  final Color? inactiveColor;
  final double dot;
  final double pill;
  final double spacing;

  const AppPillPageIndicator({
    super.key,
    required this.controller,
    required this.count,
    this.activeColor,
    this.inactiveColor,
    this.dot = 6,
    this.pill = 22,
    this.spacing = 5,
  });

  @override
  Widget build(BuildContext context) {
    final active = activeColor ?? Colors.white;
    final inactive = inactiveColor ?? Colors.white.withValues(alpha: 0.45);
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        final page = controller.hasClients && controller.position.hasContentDimensions
            ? (controller.page ?? controller.initialPage.toDouble())
            : controller.initialPage.toDouble();
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (var i = 0; i < count; i++)
              () {
                // 1 when this pill is the current page, 0 when a full page away
                final t = (1 - (page - i).abs()).clamp(0.0, 1.0);
                final eased = Curves.easeOut.transform(t);
                return Container(
                  margin: EdgeInsets.symmetric(horizontal: spacing / 2),
                  width: dot + (pill - dot) * eased,
                  height: dot,
                  decoration: BoxDecoration(
                    color: Color.lerp(inactive, active, eased),
                    borderRadius: BorderRadius.circular(dot),
                  ),
                );
              }(),
          ],
        );
      },
    );
  }
}
