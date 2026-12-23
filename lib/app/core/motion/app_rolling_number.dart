import 'package:flutter/material.dart';

import 'app_motion.dart';

/// An odometer: when the value changes each digit rolls to its new place, the rightmost digits
/// first, the way a mechanical counter turns. Digits that do not change stay still.
class AppRollingNumber extends StatelessWidget {
  final int value;
  final TextStyle style;
  final Duration duration;

  const AppRollingNumber({
    super.key,
    required this.value,
    required this.style,
    this.duration = AppMotion.slow,
  });

  @override
  Widget build(BuildContext context) {
    final text = value.abs().toString();
    final digits = text.split('');
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (value < 0) Text('-', style: style),
          for (var i = 0; i < digits.length; i++)
            _RollingDigit(
              // Key by place value so units stay units when the number grows
              key: ValueKey(digits.length - i),
              digit: int.parse(digits[i]),
              style: style,
              duration: duration + AppMotion.stagger * (digits.length - 1 - i),
            ),
        ],
      ),
    );
  }
}

class _RollingDigit extends StatelessWidget {
  final int digit;
  final TextStyle style;
  final Duration duration;

  const _RollingDigit({
    super.key,
    required this.digit,
    required this.style,
    required this.duration,
  });

  @override
  Widget build(BuildContext context) {
    final scaler = MediaQuery.textScalerOf(context);
    final widths = List<double>.generate(10, (n) {
      final painter = TextPainter(
        text: TextSpan(text: '$n', style: style),
        textDirection: TextDirection.ltr,
        textScaler: scaler,
      )..layout();
      return painter.width;
    });
    final h = (TextPainter(
      text: TextSpan(text: '8', style: style),
      textDirection: TextDirection.ltr,
      textScaler: scaler,
    )..layout())
        .height;

    return TweenAnimationBuilder<double>(
      tween: Tween(end: digit.toDouble()),
      duration: duration,
      curve: AppMotion.emphasized,
      builder: (context, v, _) {
        final base = v.floor();
        final frac = v - base;
        // The slot breathes from one digit's width to the next as it rolls
        final w = widths[base % 10] + (widths[(base + 1) % 10] - widths[base % 10]) * frac;
        return SizedBox(
          width: w,
          height: h,
          child: ClipRect(
            child: Stack(
              children: [
                for (final (n, offset) in [(base, -frac), (base + 1, 1 - frac)])
                  if (offset > -1 && offset < 1)
                    Positioned(
                      left: -4,
                      right: -4,
                      top: offset * h,
                      child: Opacity(
                        opacity: (1 - offset.abs()).clamp(0.0, 1.0),
                        child: Text('${n % 10}', textAlign: TextAlign.center, style: style),
                      ),
                    ),
              ],
            ),
          ),
        );
      },
    );
  }
}
