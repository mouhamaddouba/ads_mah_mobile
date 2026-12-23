import 'package:flutter/material.dart';

import 'app_motion.dart';

/// A [Wrap] whose children (each with its own key) pop in when they appear and fold away
/// sideways when they are removed, while the others glide to their new places.
class AppAnimatedWrap extends StatefulWidget {
  final List<Widget> children;
  final double spacing;
  final double runSpacing;

  const AppAnimatedWrap({
    super.key,
    required this.children,
    this.spacing = 8,
    this.runSpacing = 8,
  });

  @override
  State<AppAnimatedWrap> createState() => _AppAnimatedWrapState();
}

class _Entry {
  final Key key;
  Widget child;
  bool leaving = false;

  _Entry(this.key, this.child);
}

class _AppAnimatedWrapState extends State<AppAnimatedWrap> {
  late List<_Entry> _entries = [for (final c in widget.children) _Entry(c.key!, c)];
  bool _first = true;

  @override
  void didUpdateWidget(covariant AppAnimatedWrap oldWidget) {
    super.didUpdateWidget(oldWidget);
    _first = false;
    final oldByKey = {for (final e in _entries) e.key: e};
    final next = <_Entry>[
      for (final c in widget.children)
        (oldByKey[c.key]?..child = c..leaving = false) ?? _Entry(c.key!, c),
    ];
    final incomingKeys = {for (final c in widget.children) c.key};
    // Leaving entries stay where they were while they fold away
    for (var i = 0; i < _entries.length; i++) {
      final e = _entries[i];
      if (incomingKeys.contains(e.key)) continue;
      e.leaving = true;
      next.insert(i.clamp(0, next.length), e);
    }
    _entries = next;
  }

  void _remove(Key key) {
    if (!mounted) return;
    setState(() => _entries.removeWhere((e) => e.key == key && e.leaving));
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedSize(
      duration: AppMotion.medium,
      curve: AppMotion.emphasized,
      alignment: AlignmentDirectional.topStart,
      child: Wrap(
        spacing: widget.spacing,
        runSpacing: widget.runSpacing,
        children: [
          for (var i = 0; i < _entries.length; i++)
            _AnimatedChild(
              key: _entries[i].key,
              leaving: _entries[i].leaving,
              delay: _first ? AppMotion.stagger * i : Duration.zero,
              onGone: () => _remove(_entries[i].key),
              child: _entries[i].child,
            ),
        ],
      ),
    );
  }
}

class _AnimatedChild extends StatefulWidget {
  final Widget child;
  final bool leaving;
  final Duration delay;
  final VoidCallback onGone;

  const _AnimatedChild({
    super.key,
    required this.child,
    required this.leaving,
    required this.delay,
    required this.onGone,
  });

  @override
  State<_AnimatedChild> createState() => _AnimatedChildState();
}

class _AnimatedChildState extends State<_AnimatedChild> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: AppMotion.slow, reverseDuration: AppMotion.medium);

  @override
  void initState() {
    super.initState();
    Future<void>.delayed(widget.delay, () {
      if (mounted && !widget.leaving) _c.forward();
    });
  }

  @override
  void didUpdateWidget(covariant _AnimatedChild oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.leaving && !oldWidget.leaving) {
      _c.reverse().whenComplete(() {
        if (mounted && widget.leaving) widget.onGone();
      });
    } else if (!widget.leaving && oldWidget.leaving) {
      _c.forward();
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _c,
      child: widget.child,
      builder: (context, child) {
        final forward = _c.status == AnimationStatus.forward || _c.status == AnimationStatus.completed;
        final t = (forward ? AppMotion.softBack : AppMotion.emphasizedAccelerate.flipped).transform(_c.value);
        return Align(
          alignment: AlignmentDirectional.centerStart,
          widthFactor: Curves.easeOut.transform(_c.value).clamp(0.0, 1.0),
          child: Opacity(
            opacity: _c.value.clamp(0.0, 1.0),
            child: Transform.scale(scale: 0.7 + 0.3 * t, child: child),
          ),
        );
      },
    );
  }
}
