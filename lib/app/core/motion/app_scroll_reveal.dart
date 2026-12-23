import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

/// Tells its builder once the widget has scrolled into view (a part of it inside the nearest
/// scrollable's viewport), so an entrance can play when the eye actually reaches it instead of
/// off screen while the page loads. A widget built above the viewport (already scrolled past)
/// counts as revealed. Stays revealed afterwards.
class AppScrollReveal extends StatefulWidget {
  final Widget Function(BuildContext context, bool revealed) builder;

  /// Fraction of the viewport height, measured from its bottom edge, that the widget's top must
  /// pass before it counts as visible.
  final double inset;

  const AppScrollReveal({
    super.key,
    required this.builder,
    this.inset = 0.08,
  });

  @override
  State<AppScrollReveal> createState() => _AppScrollRevealState();
}

class _AppScrollRevealState extends State<AppScrollReveal> {
  bool _revealed = false;
  ScrollPosition? _position;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final position = Scrollable.maybeOf(context)?.position;
    if (position != _position) {
      _position?.removeListener(_onScroll);
      _position = position;
      _position?.addListener(_onScroll);
    }
    _scheduleCheck();
  }

  bool _checkScheduled = false;

  // Positions are only up to date after the next layout, so check after the frame
  void _onScroll() => _scheduleCheck();

  void _scheduleCheck() {
    if (_checkScheduled || _revealed) return;
    _checkScheduled = true;
    SchedulerBinding.instance.addPostFrameCallback((_) {
      _checkScheduled = false;
      _check();
    });
    SchedulerBinding.instance.ensureVisualUpdate();
  }

  void _check() {
    if (_revealed || !mounted) return;
    final box = context.findRenderObject() as RenderBox?;
    if (box == null || !box.hasSize || !box.attached) return;

    final scrollable = Scrollable.maybeOf(context);
    final viewport = scrollable?.context.findRenderObject() as RenderBox?;
    final double top;
    final double viewportTop;
    final double viewportHeight;
    if (viewport == null || !viewport.hasSize) {
      top = box.localToGlobal(Offset.zero).dy;
      viewportTop = 0;
      viewportHeight = MediaQuery.sizeOf(context).height;
    } else {
      top = box.localToGlobal(Offset.zero, ancestor: viewport).dy;
      viewportTop = 0;
      viewportHeight = viewport.size.height;
    }
    // Also counts as seen once it has been scrolled past (rebuilt above the viewport)
    final visible = top < viewportTop + viewportHeight * (1 - widget.inset);
    if (visible) {
      setState(() => _revealed = true);
      _position?.removeListener(_onScroll);
    }
  }

  @override
  void dispose() {
    _position?.removeListener(_onScroll);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.builder(context, _revealed);
}
