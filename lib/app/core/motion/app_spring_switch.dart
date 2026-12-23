import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';
import 'package:flutter/services.dart';

import 'app_motion.dart';

/// A switch whose thumb is a little drop: it widens under the finger, travels on a spring,
/// stretches with its own speed and lands with a soft wobble. The track tints as the thumb passes.
class AppSpringSwitch extends StatefulWidget {
  final bool value;
  final ValueChanged<bool>? onChanged;
  final Color? activeColor;

  const AppSpringSwitch({
    super.key,
    required this.value,
    required this.onChanged,
    this.activeColor,
  });

  @override
  State<AppSpringSwitch> createState() => _AppSpringSwitchState();
}

class _AppSpringSwitchState extends State<AppSpringSwitch> with TickerProviderStateMixin {
  static const _width = 52.0;
  static const _height = 32.0;
  static const _thumb = 26.0;

  static const _spring = SpringDescription(mass: 1, stiffness: 380, damping: 22);

  late final AnimationController _position = AnimationController.unbounded(vsync: this, value: widget.value ? 1 : 0);
  late final AnimationController _press = AnimationController(vsync: this, duration: AppMotion.quick);

  @override
  void didUpdateWidget(covariant AppSpringSwitch oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.value != widget.value) {
      _position.animateWith(SpringSimulation(_spring, _position.value, widget.value ? 1 : 0, _position.velocity));
    }
  }

  @override
  void dispose() {
    _position.dispose();
    _press.dispose();
    super.dispose();
  }

  void _toggle() {
    if (widget.onChanged == null) return;
    HapticFeedback.lightImpact();
    widget.onChanged!(!widget.value);
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final active = widget.activeColor ?? scheme.primary;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final enabled = widget.onChanged != null;

    return Semantics(
      toggled: widget.value,
      enabled: enabled,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: enabled ? (_) => _press.forward() : null,
        onTapCancel: () => _press.reverse(),
        onTapUp: (_) => _press.reverse(),
        onTap: enabled ? _toggle : null,
        child: Opacity(
          opacity: enabled ? 1 : 0.45,
          child: AnimatedBuilder(
            animation: Listenable.merge([_position, _press]),
            builder: (context, _) {
              final t = _position.value;
              final tc = t.clamp(0.0, 1.0);
              final speed = _position.velocity.abs();
              final pressGrow = 6 * Curves.easeOut.transform(_press.value);
              final stretch = (speed * 2.2).clamp(0.0, 10.0);
              final thumbW = _thumb + pressGrow + stretch;
              final thumbH = _thumb - stretch * 0.18;
              const travel = _width - _thumb - 6;
              // The grown thumb keeps its outer edge anchored
              var x = 3 + t * travel - (pressGrow + stretch) * tc;
              if (rtl) x = _width - x - thumbW;
              final track = Color.lerp(scheme.onSurface.withValues(alpha: isDark ? 0.18 : 0.12), active, tc)!;

              return SizedBox(
                width: _width,
                height: _height,
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: track,
                          borderRadius: BorderRadius.circular(_height / 2),
                        ),
                      ),
                    ),
                    Positioned(
                      left: x,
                      top: (_height - thumbH) / 2,
                      width: thumbW,
                      height: thumbH,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(thumbH / 2),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.16),
                              blurRadius: 6,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
