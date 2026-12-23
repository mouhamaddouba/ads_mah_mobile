import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'app_motion.dart';

/// "Paper stack" page transition used by every route of the app.
///
/// The new page slides in from the reading edge with rounded corners that square off as it lands,
/// while the page underneath sinks back, shrinks a little and dims, like a sheet of paper laid on
/// top of another. Swiping from the leading edge (the right edge in Arabic) drags the page away
/// with the finger, on every platform.
class AppDepthPageTransitionsBuilder extends PageTransitionsBuilder {
  const AppDepthPageTransitionsBuilder();

  @override
  Duration get transitionDuration => AppMotion.page;

  @override
  Duration get reverseTransitionDuration => AppMotion.pageReverse;

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    return _DepthTransition(
      route: route,
      animation: animation,
      secondaryAnimation: secondaryAnimation,
      child: child,
    );
  }
}

class _DepthTransition extends StatefulWidget {
  final PageRoute<dynamic> route;
  final Animation<double> animation;
  final Animation<double> secondaryAnimation;
  final Widget child;

  const _DepthTransition({
    required this.route,
    required this.animation,
    required this.secondaryAnimation,
    required this.child,
  });

  @override
  State<_DepthTransition> createState() => _DepthTransitionState();
}

class _DepthTransitionState extends State<_DepthTransition> {
  static const _edgeWidth = 26.0;
  static const _minFlingVelocity = 700.0;

  bool _dragging = false;

  // ignore: invalid_use_of_protected_member
  AnimationController? get _controller => (widget.route as TransitionRoute<dynamic>).controller;

  bool get _canSwipeBack => widget.route.popGestureEnabled && !widget.route.isFirst && !widget.route.fullscreenDialog;

  bool get _isRtl => Directionality.of(context) == TextDirection.rtl;

  double _dragSign() => _isRtl ? -1 : 1;

  void _onDragStart(DragStartDetails details) {
    if (!_canSwipeBack) return;
    _dragging = true;
    widget.route.navigator?.didStartUserGesture();
  }

  void _onDragUpdate(DragUpdateDetails details) {
    final controller = _controller;
    if (!_dragging || controller == null) return;
    final width = context.size?.width ?? 1;
    controller.value = (controller.value - details.primaryDelta! / width * _dragSign()).clamp(0.0, 1.0);
  }

  void _onDragEnd(DragEndDetails details) {
    final controller = _controller;
    final navigator = widget.route.navigator;
    if (!_dragging || controller == null || navigator == null) return;
    _dragging = false;

    final velocity = details.velocity.pixelsPerSecond.dx * _dragSign();
    final bool animateForward;
    if (velocity.abs() >= _minFlingVelocity) {
      animateForward = velocity <= 0;
    } else {
      animateForward = controller.value > 0.5;
    }

    if (animateForward) {
      final ms = math.max(140, (AppMotion.page.inMilliseconds * (1 - controller.value)).round());
      controller.animateTo(1, duration: Duration(milliseconds: ms), curve: AppMotion.emphasizedDecelerate);
    } else {
      HapticFeedback.selectionClick();
      navigator.pop();
      if (controller.isAnimating) {
        final ms = math.max(140, (AppMotion.pageReverse.inMilliseconds * controller.value).round());
        controller.animateBack(0, duration: Duration(milliseconds: ms), curve: AppMotion.emphasizedDecelerate);
      }
    }

    if (controller.isAnimating) {
      late AnimationStatusListener listener;
      listener = (status) {
        navigator.didStopUserGesture();
        controller.removeStatusListener(listener);
      };
      controller.addStatusListener(listener);
    } else {
      navigator.didStopUserGesture();
    }
  }

  @override
  Widget build(BuildContext context) {
    final sign = _dragSign();
    return AnimatedBuilder(
      animation: Listenable.merge([widget.animation, widget.secondaryAnimation]),
      child: widget.child,
      builder: (context, child) {
        final gesture = widget.route.popGestureInProgress;
        final raw = widget.animation.value;
        final rawSecondary = widget.secondaryAnimation.value;
        final t = gesture ? raw : AppMotion.emphasized.transform(raw);
        final s = gesture ? rawSecondary : AppMotion.emphasized.transform(rawSecondary);
        final width = MediaQuery.sizeOf(context).width;

        // Incoming page
        final dx = (1 - t) * width * 0.92 * sign;
        final radius = 28.0 * (1 - t) + 22.0 * s;
        final scale = 1 - 0.065 * s;
        final dxBack = -s * width * 0.08 * sign;
        final scrim = 0.22 * s;
        final shadow = (1 - t) > 0.001 && t > 0.001;

        // Same tree shape in every frame: a structural change here would rebuild the page
        // (and lose its state) each time a route is pushed on top of it.
        final Widget page = Stack(
          fit: StackFit.passthrough,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(radius),
              clipBehavior: radius > 0.5 ? Clip.antiAlias : Clip.none,
              child: child,
            ),
            Positioned.fill(
              child: IgnorePointer(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(radius),
                    color: Colors.black.withValues(alpha: scrim),
                  ),
                ),
              ),
            ),
          ],
        );

        return Stack(
          fit: StackFit.expand,
          children: [
            Transform.translate(
              offset: Offset(dx + dxBack, 0),
              child: Transform.scale(
                scale: scale,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(radius),
                    boxShadow: shadow
                        ? [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.16 * (1 - t) + 0.04),
                              blurRadius: 32,
                              offset: Offset(-8 * sign, 0),
                            ),
                          ]
                        : const [],
                  ),
                  child: page,
                ),
              ),
            ),
            // Edge swipe-back zone (kept in the tree at all times so the gesture survives rebuilds)
            PositionedDirectional(
              start: 0,
              top: 0,
              bottom: 0,
              width: _edgeWidth,
              child: GestureDetector(
                behavior: HitTestBehavior.translucent,
                onHorizontalDragStart: _canSwipeBack ? _onDragStart : null,
                onHorizontalDragUpdate: _canSwipeBack ? _onDragUpdate : null,
                onHorizontalDragEnd: _canSwipeBack ? _onDragEnd : null,
                onHorizontalDragCancel: () {
                  if (_dragging) _onDragEnd(DragEndDetails());
                },
              ),
            ),
          ],
        );
      },
    );
  }
}
