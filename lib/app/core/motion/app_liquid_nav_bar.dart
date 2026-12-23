import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';
import 'package:flutter/services.dart';

import 'app_motion.dart';

class AppLiquidNavItem {
  final String key;
  final IconData icon;
  final IconData activeIcon;
  final String label;
  final int badge;

  const AppLiquidNavItem({
    required this.key,
    required this.icon,
    required this.activeIcon,
    required this.label,
    this.badge = 0,
  });
}

/// Floating glass navigation bar with a liquid indicator.
///
/// The indicator is a drop of ink whose front edge and back edge follow two different springs:
/// when you change tab it stretches toward the new tab, thins out like a real drop, then the back
/// edge catches up and it settles round again.
class AppLiquidNavBar extends StatefulWidget {
  final List<AppLiquidNavItem> items;
  final String selectedKey;
  final ValueChanged<String> onSelected;

  const AppLiquidNavBar({
    super.key,
    required this.items,
    required this.selectedKey,
    required this.onSelected,
  });

  @override
  State<AppLiquidNavBar> createState() => _AppLiquidNavBarState();
}

class _AppLiquidNavBarState extends State<AppLiquidNavBar> with TickerProviderStateMixin {
  late final AnimationController _lead = AnimationController.unbounded(vsync: this, value: _index.toDouble());
  late final AnimationController _trail = AnimationController.unbounded(vsync: this, value: _index.toDouble());

  int get _index => math.max(0, widget.items.indexWhere((e) => e.key == widget.selectedKey));

  @override
  void didUpdateWidget(covariant AppLiquidNavBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    final target = _index.toDouble();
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

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bottom = MediaQuery.paddingOf(context).bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(18, 0, 18, math.max(bottom, 12) + 2),
      child: Container(
        height: 68,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(34),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: isDark ? 0.45 : 0.12),
              blurRadius: 30,
              offset: const Offset(0, 12),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(34),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: scheme.surface.withValues(alpha: isDark ? 0.72 : 0.80),
                borderRadius: BorderRadius.circular(34),
                border: Border.all(color: scheme.onSurface.withValues(alpha: 0.07)),
              ),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final count = widget.items.length;
                  final slot = constraints.maxWidth / count;
                  final rtl = Directionality.of(context) == TextDirection.rtl;
                  double xOf(double index) => rtl ? constraints.maxWidth - (index + 0.5) * slot : (index + 0.5) * slot;

                  return Stack(
                    children: [
                      // Liquid indicator
                      AnimatedBuilder(
                        animation: Listenable.merge([_lead, _trail]),
                        builder: (context, _) {
                          final a = xOf(_lead.value);
                          final b = xOf(_trail.value);
                          final stretch = (a - b).abs();
                          final baseWidth = slot - 14;
                          final width = baseWidth + stretch;
                          // Volume is conserved: the longer the drop, the thinner it gets
                          final height = 52 / math.sqrt(1 + stretch / baseWidth * 0.9);
                          final left = math.min(a, b) - baseWidth / 2;
                          return Positioned(
                            left: left,
                            top: (68 - height) / 2 - 1,
                            width: width,
                            height: height,
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(height / 2),
                                gradient: LinearGradient(
                                  colors: [
                                    scheme.primary,
                                    Color.lerp(scheme.primary, scheme.tertiary, 0.55)!,
                                  ],
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: scheme.primary.withValues(alpha: 0.35),
                                    blurRadius: 16,
                                    offset: const Offset(0, 6),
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
                              child: _NavItem(
                                item: widget.items[i],
                                selected: i == _index,
                                onTap: () {
                                  if (widget.items[i].key == widget.selectedKey) return;
                                  HapticFeedback.selectionClick();
                                  widget.onSelected(widget.items[i].key);
                                },
                              ),
                            ),
                        ],
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final AppLiquidNavItem item;
  final bool selected;
  final VoidCallback onTap;

  const _NavItem({
    required this.item,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final color = selected ? scheme.onPrimary : scheme.onSurface.withValues(alpha: 0.55);
    return Semantics(
      selected: selected,
      button: true,
      label: item.label,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Center(
          child: TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: selected ? 1 : 0),
            duration: AppMotion.medium,
            curve: AppMotion.softBack,
            builder: (context, t, _) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Transform.translate(
                    offset: Offset(0, -3 * t),
                    child: Transform.scale(
                      scale: 1 + 0.08 * t,
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          AnimatedSwitcher(
                            duration: AppMotion.quick,
                            transitionBuilder: (child, animation) => ScaleTransition(
                              scale: Tween(begin: 0.6, end: 1.0).animate(animation),
                              child: FadeTransition(opacity: animation, child: child),
                            ),
                            child: Icon(
                              selected ? item.activeIcon : item.icon,
                              key: ValueKey(selected),
                              color: color,
                              size: 24,
                            ),
                          ),
                          if (item.badge > 0)
                            PositionedDirectional(
                              top: -4,
                              end: -8,
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                                decoration: BoxDecoration(
                                  color: scheme.error,
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(color: scheme.surface, width: 1.5),
                                ),
                                child: Text(
                                  '${item.badge}',
                                  style: TextStyle(color: scheme.onError, fontSize: 10, fontWeight: FontWeight.w800, height: 1.3),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                  ClipRect(
                    child: Align(
                      heightFactor: t.clamp(0.0, 1.0),
                      child: Opacity(
                        opacity: t.clamp(0.0, 1.0),
                        child: Padding(
                          padding: const EdgeInsets.only(top: 1),
                          child: Text(
                            item.label,
                            maxLines: 1,
                            style: TextStyle(
                              color: color,
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              height: 1.2,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
