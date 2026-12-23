import 'dart:ui';

import 'package:flutter/material.dart';

import 'app_motion.dart';

/// Content arrives the way ink settles on paper: it rises a few pixels, sharpens from a soft
/// blur and fades in. Pass an [index] to stagger items of a list.
class AppEntrance extends StatefulWidget {
  final Widget child;
  final int index;
  final Duration delay;
  final double offsetY;
  final double blur;
  final Duration duration;

  const AppEntrance({
    super.key,
    required this.child,
    this.index = 0,
    this.delay = Duration.zero,
    this.offsetY = 18,
    this.blur = 6,
    this.duration = AppMotion.slow,
  });

  @override
  State<AppEntrance> createState() => _AppEntranceState();
}

class _AppEntranceState extends State<AppEntrance> with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: widget.duration,
  );

  late final Animation<double> _t = CurvedAnimation(
    parent: _controller,
    curve: AppMotion.emphasizedDecelerate,
  );

  @override
  void initState() {
    super.initState();
    final delay = widget.delay + AppMotion.stagger * widget.index.clamp(0, 12);
    if (delay == Duration.zero) {
      _controller.forward();
    } else {
      Future<void>.delayed(delay, () {
        if (mounted) _controller.forward();
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _t,
      child: widget.child,
      builder: (context, child) {
        // The tree keeps the same shape for the whole animation and after it ends,
        // so the child is never rebuilt from scratch when the entrance finishes.
        final t = _t.value.clamp(0.0, 1.0);
        final sigma = (1 - t) * widget.blur;
        return ImageFiltered(
          enabled: sigma > 0.3,
          imageFilter: ImageFilter.blur(sigmaX: sigma, sigmaY: sigma),
          child: Opacity(
            opacity: t,
            child: Transform.translate(
              offset: Offset(0, (1 - t) * widget.offsetY),
              child: child,
            ),
          ),
        );
      },
    );
  }
}
