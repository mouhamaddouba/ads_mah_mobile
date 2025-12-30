import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

class AppAnimationWidget extends HookWidget {
  final Widget child;
  final bool isAnimating;
  final Duration duration;
  final Duration reverseDuration;
  final double lowerBound;
  final double upperBound;

  const AppAnimationWidget({
    super.key,
    required this.child,
    required this.isAnimating,
    this.duration = const Duration(
      milliseconds: 500,
    ),
    this.reverseDuration = const Duration(
      milliseconds: 500,
    ),
    this.lowerBound = 0.7,
    this.upperBound = 1.0,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    final controller = useAnimationController(
      duration: duration,
      reverseDuration: reverseDuration,
      lowerBound: lowerBound,
      upperBound: upperBound,
      initialValue: 1.0, // Important for first build
    );

    useEffect(
      () {
        if (!isAnimating) {
          controller.stop();
          controller.animateTo(
            1.0,
          );
          // controller.reset(); // To lower bound (Useless)
        } else {
          if (!controller.isAnimating) {
            controller.repeat(
              reverse: true,
            );
          }
        }

        return null;
      },
      [
        isAnimating,
      ],
    );

    // final animation = useAnimation(
    //   controller,
    // );

    return ScaleTransition(
      scale: controller,
      child: child,
    );
  }
}