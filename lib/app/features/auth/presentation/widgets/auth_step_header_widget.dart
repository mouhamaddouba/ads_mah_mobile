import 'package:ads_mah_mobile/app/core/motion/app_motion.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/widgets/auth_texts.dart';
import 'package:flutter/material.dart';

/// Where you are in a multi step flow: a row of segments that fill like ink, the step count
/// and what this step asks for, swapped with a soft rise.
class AuthStepHeaderWidget extends StatelessWidget {
  final int current;
  final int total;
  final String description;

  const AuthStepHeaderWidget({
    super.key,
    required this.current,
    required this.total,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final texts = AuthTexts.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: List.generate(total, (i) {
            final filled = i < current;
            return Expanded(
              child: Container(
                height: 5,
                margin: EdgeInsetsDirectional.only(end: i == total - 1 ? 0 : 6),
                decoration: BoxDecoration(
                  color: scheme.onSurface.withValues(alpha: 0.07),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: TweenAnimationBuilder<double>(
                    tween: Tween(end: filled ? 1 : 0),
                    duration: AppMotion.slow + AppMotion.stagger * i,
                    curve: AppMotion.emphasized,
                    builder: (context, v, _) => FractionallySizedBox(
                      widthFactor: v,
                      child: Container(
                        decoration: BoxDecoration(
                          color: i == current - 1 ? scheme.primary : scheme.primary.withValues(alpha: 0.55),
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            );
          }),
        ),
        const SizedBox(height: 14),
        AnimatedSwitcher(
          duration: AppMotion.medium,
          switchInCurve: AppMotion.emphasized,
          switchOutCurve: AppMotion.emphasizedAccelerate,
          layoutBuilder: (current, previous) => Stack(
            alignment: AlignmentDirectional.topStart,
            children: [...previous, if (current != null) current],
          ),
          transitionBuilder: (child, animation) => FadeTransition(
            opacity: animation,
            child: SlideTransition(
              position: Tween(begin: const Offset(0, 0.3), end: Offset.zero).animate(animation),
              child: child,
            ),
          ),
          child: Column(
            key: ValueKey(current),
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${texts.step} $current ${texts.of} $total',
                style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w800, color: scheme.primary),
              ),
              const SizedBox(height: 2),
              Text(
                description,
                style: TextStyle(fontSize: 15, height: 1.55, color: scheme.onSurface.withValues(alpha: 0.62)),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
