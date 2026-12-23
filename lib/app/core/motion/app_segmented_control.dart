import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';
import 'package:flutter/services.dart';

import 'app_motion.dart';

class AppSegment {
  final String label;
  final IconData? icon;

  /// A small count shown after the label (hidden when null or 0).
  final int? count;

  const AppSegment({
    required this.label,
    this.icon,
    this.count,
  });
}

/// Calm segmented control with a liquid thumb.
///
/// The thumb is a raised paper chip whose two edges follow two springs: changing segment stretches
/// it toward the new one, then the back edge catches up and it lands, like the liquid nav bar but
/// quieter. Dragging across the track scrubs the selection.
class AppSegmentedControl extends StatefulWidget {
  final List<AppSegment> segments;
  final int selectedIndex;
  final ValueChanged<int> onChanged;
  final double height;
  final Key? Function(int index)? segmentKey;

  const AppSegmentedControl({
    super.key,
    required this.segments,
    required this.selectedIndex,
    required this.onChanged,
    this.height = 44,
    this.segmentKey,
  });

  @override
  State<AppSegmentedControl> createState() => _AppSegmentedControlState();
}

class _AppSegmentedControlState extends State<AppSegmentedControl> with TickerProviderStateMixin {
  late final AnimationController _lead = AnimationController.unbounded(vsync: this, value: widget.selectedIndex.toDouble());
  late final AnimationController _trail = AnimationController.unbounded(vsync: this, value: widget.selectedIndex.toDouble());

  @override
  void didUpdateWidget(covariant AppSegmentedControl oldWidget) {
    super.didUpdateWidget(oldWidget);
    final target = widget.selectedIndex.toDouble();
    if (_lead.value != target || _lead.isAnimating) {
      _lead.animateWith(SpringSimulation(AppMotion.travelSpring, _lead.value, target, _lead.velocity));
      _trail.animateWith(SpringSimulation(AppMotion.lagSpring, _trail.value, target, _trail.velocity));
    }
  }

  @override
  void dispose() {
    _lead.dispose();
    _trail.dispose();
    super.dispose();
  }

  void _select(int index) {
    if (index == widget.selectedIndex || index < 0 || index >= widget.segments.length) return;
    HapticFeedback.selectionClick();
    widget.onChanged(index);
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    const pad = 4.0;

    return Container(
      height: widget.height,
      padding: const EdgeInsets.all(pad),
      decoration: BoxDecoration(
        color: scheme.onSurface.withValues(alpha: isDark ? 0.08 : 0.05),
        borderRadius: BorderRadius.circular(widget.height / 2),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final count = widget.segments.length;
          final slot = constraints.maxWidth / count;
          double leftOf(double index) => rtl ? constraints.maxWidth - (index + 1) * slot : index * slot;
          int indexAt(double dx) {
            final i = (dx / slot).floor().clamp(0, count - 1);
            return rtl ? count - 1 - i : i;
          }

          return GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTapUp: (d) => _select(indexAt(d.localPosition.dx)),
            onHorizontalDragUpdate: (d) => _select(indexAt(d.localPosition.dx)),
            child: Stack(
              children: [
                AnimatedBuilder(
                  animation: Listenable.merge([_lead, _trail]),
                  builder: (context, _) {
                    final a = leftOf(_lead.value);
                    final b = leftOf(_trail.value);
                    final stretch = (a - b).abs();
                    final h = constraints.maxHeight;
                    // Volume is kept: a stretched thumb gets a little thinner
                    final height = h / math.sqrt(1 + stretch / slot * 0.35);
                    return Positioned(
                      left: math.min(a, b),
                      width: slot + stretch,
                      top: (h - height) / 2,
                      height: height,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: isDark ? Color.lerp(scheme.surface, Colors.white, 0.10) : scheme.surface,
                          borderRadius: BorderRadius.circular(height / 2),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: isDark ? 0.30 : 0.08),
                              blurRadius: 10,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
                Row(
                  children: [
                    for (var i = 0; i < count; i++)
                      Expanded(
                        key: widget.segmentKey?.call(i),
                        child: _SegmentLabel(
                          segment: widget.segments[i],
                          selected: i == widget.selectedIndex,
                        ),
                      ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _SegmentLabel extends StatelessWidget {
  final AppSegment segment;
  final bool selected;

  const _SegmentLabel({
    required this.segment,
    required this.selected,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Semantics(
      button: true,
      selected: selected,
      label: segment.label,
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: selected ? 1 : 0),
        duration: AppMotion.medium,
        curve: AppMotion.emphasized,
        builder: (context, t, _) {
          final color = Color.lerp(scheme.onSurface.withValues(alpha: 0.5), scheme.onSurface, t)!;
          final count = segment.count ?? 0;
          return Center(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (segment.icon != null) ...[
                  Icon(segment.icon, size: 17, color: Color.lerp(color, scheme.primary, t)),
                  const SizedBox(width: 6),
                ],
                Flexible(
                  child: Text(
                    segment.label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 13.5,
                      height: 1.2,
                      fontWeight: FontWeight.lerp(FontWeight.w600, FontWeight.w800, t),
                      color: color,
                    ),
                  ),
                ),
                AnimatedSize(
                  duration: AppMotion.medium,
                  curve: AppMotion.emphasized,
                  child: count <= 0
                      ? const SizedBox.shrink()
                      : Padding(
                          padding: const EdgeInsetsDirectional.only(start: 6),
                          child: Container(
                            constraints: const BoxConstraints(minWidth: 20),
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                            decoration: BoxDecoration(
                              color: Color.lerp(scheme.onSurface.withValues(alpha: 0.08), scheme.primary.withValues(alpha: 0.14), t),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              '$count',
                              textAlign: TextAlign.center,
                              style: TextStyle(fontSize: 11.5, height: 1.4, fontWeight: FontWeight.w800, color: Color.lerp(color, scheme.primary, t)),
                            ),
                          ),
                        ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
