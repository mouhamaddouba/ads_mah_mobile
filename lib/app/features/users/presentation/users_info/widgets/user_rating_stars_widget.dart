import 'package:ads_mah_mobile/app/core/motion/app_motion.dart';
import 'package:flutter/material.dart';

/// Five small stars filled up to [rating]. Each star pops in a beat after the previous one.
class UserRatingStarsWidget extends StatelessWidget {
  final double rating;
  final double size;
  final bool animate;

  const UserRatingStarsWidget({
    super.key,
    required this.rating,
    this.size = 15,
    this.animate = true,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    const gold = Color(0xFFF2B33D);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < 5; i++)
          TweenAnimationBuilder<double>(
            tween: Tween(begin: animate ? 0 : 1, end: 1),
            duration: Duration(milliseconds: 380 + i * 70),
            curve: Interval(i * 0.12, 1, curve: AppMotion.softBack),
            builder: (context, t, child) => Transform.scale(scale: t, child: child),
            child: Icon(
              rating >= i + 0.75
                  ? Icons.star_rounded
                  : rating >= i + 0.25
                      ? Icons.star_half_rounded
                      : Icons.star_outline_rounded,
              size: size,
              color: rating >= i + 0.25 ? gold : scheme.onSurface.withValues(alpha: 0.22),
            ),
          ),
      ],
    );
  }
}
