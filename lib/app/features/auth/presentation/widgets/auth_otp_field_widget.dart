import 'package:ads_mah_mobile/app/core/motion/app_motion.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pinput/pinput.dart';

/// One-time code boxes. The focused box lifts with a pistachio ring, digits pop in with a
/// little overshoot as they land, filled boxes keep a soft tint, and a wrong code turns the
/// row to the error color.
class AuthOtpFieldWidget extends StatelessWidget {
  final TextEditingController controller;
  final int length;
  final bool enabled;
  final bool hasError;
  final ValueChanged<String>? onCompleted;

  const AuthOtpFieldWidget({
    super.key,
    required this.controller,
    required this.length,
    this.enabled = true,
    this.hasError = false,
    this.onCompleted,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    const size = 50.0;
    final base = PinTheme(
      width: size,
      height: size + 6,
      textStyle: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: scheme.onSurface),
      decoration: BoxDecoration(
        color: scheme.onSurface.withValues(alpha: 0.045),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: scheme.onSurface.withValues(alpha: 0.07)),
      ),
    );

    return Directionality(
      textDirection: TextDirection.ltr,
      child: Pinput(
        controller: controller,
        length: length,
        enabled: enabled,
        forceErrorState: hasError,
        keyboardType: TextInputType.number,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        hapticFeedbackType: HapticFeedbackType.selectionClick,
        pinAnimationType: PinAnimationType.scale,
        animationCurve: AppMotion.softBack,
        animationDuration: AppMotion.medium,
        separatorBuilder: (_) => const SizedBox(width: 8),
        onCompleted: onCompleted,
        defaultPinTheme: base,
        focusedPinTheme: base.copyWith(
          decoration: base.decoration!.copyWith(
            color: scheme.surface,
            border: Border.all(color: scheme.primary, width: 1.6),
            boxShadow: [BoxShadow(color: scheme.primary.withValues(alpha: 0.16), spreadRadius: 4)],
          ),
        ),
        submittedPinTheme: base.copyWith(
          textStyle: base.textStyle!.copyWith(color: scheme.primary),
          decoration: base.decoration!.copyWith(
            color: scheme.primary.withValues(alpha: 0.08),
            border: Border.all(color: scheme.primary.withValues(alpha: 0.35)),
          ),
        ),
        errorPinTheme: base.copyWith(
          textStyle: base.textStyle!.copyWith(color: scheme.error),
          decoration: base.decoration!.copyWith(
            color: scheme.error.withValues(alpha: 0.07),
            border: Border.all(color: scheme.error.withValues(alpha: 0.6)),
          ),
        ),
        disabledPinTheme: base.copyWith(
          decoration: base.decoration!.copyWith(color: scheme.onSurface.withValues(alpha: 0.025)),
        ),
        cursor: Container(
          width: 2,
          height: 22,
          decoration: BoxDecoration(color: scheme.primary, borderRadius: BorderRadius.circular(2)),
        ),
      ),
    );
  }
}
