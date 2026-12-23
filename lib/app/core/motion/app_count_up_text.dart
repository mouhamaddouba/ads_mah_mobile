import 'package:flutter/material.dart';

import 'app_motion.dart';

/// A number that counts up once, the first time it is shown, then stays still.
///
/// The digits run fast at first and slow down as they reach the value (emphasized decelerate),
/// like a meter settling on its reading. Later value changes glide from the old value.
class AppCountUpText extends StatefulWidget {
  final num value;
  final String Function(num value) format;
  final TextStyle? style;
  final Duration duration;
  final Duration delay;

  /// Where the count starts, as a fraction of [value] (0 counts from zero).
  final double startFraction;
  final TextAlign? textAlign;

  const AppCountUpText({
    super.key,
    required this.value,
    required this.format,
    this.style,
    this.duration = const Duration(milliseconds: 1100),
    this.delay = const Duration(milliseconds: 180),
    this.startFraction = 0.0,
    this.textAlign,
  });

  @override
  State<AppCountUpText> createState() => _AppCountUpTextState();
}

class _AppCountUpTextState extends State<AppCountUpText> with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: widget.duration,
  );

  late num _from = widget.value * widget.startFraction;
  late num _to = widget.value;

  @override
  void initState() {
    super.initState();
    Future<void>.delayed(widget.delay, () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void didUpdateWidget(covariant AppCountUpText oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.value != widget.value) {
      _from = _current;
      _to = widget.value;
      _controller
        ..duration = AppMotion.slow
        ..forward(from: 0);
    }
  }

  num get _current {
    final t = AppMotion.emphasizedDecelerate.transform(_controller.value);
    final v = _from + (_to - _from) * t;
    return _to is int ? v.round() : v;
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
      builder: (context, _) => Text(
        widget.format(_current),
        textAlign: widget.textAlign,
        style: (widget.style ?? const TextStyle()).copyWith(
          fontFeatures: const [FontFeature.tabularFigures()],
        ),
      ),
    );
  }
}
