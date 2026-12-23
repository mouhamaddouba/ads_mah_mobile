import 'dart:math' as math;
import 'dart:ui';

import 'package:ads_mah_mobile/app/core/motion/app_motion.dart';
import 'package:ads_mah_mobile/app/core/motion/app_pressable.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_notifications_widget.dart';
import 'package:ads_mah_mobile/app/routing/app_router_routes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../dashboard/presentation/providers/dashboard_controller_provider.dart';
import '../../values/home_texts.dart';

/// Home header: a large editorial greeting that folds away as you scroll, leaving a pinned
/// frosted bar with the search pill. The search pill travels from the body into the bar.
class HomeHeroHeaderView extends StatelessWidget {
  final VoidCallback openDrawer;
  final bool isGuest;

  const HomeHeroHeaderView({
    super.key,
    required this.openDrawer,
    required this.isGuest,
  });

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.paddingOf(context).top;
    return SliverPersistentHeader(
      pinned: true,
      delegate: _HeroDelegate(
        top: top,
        openDrawer: openDrawer,
        isGuest: isGuest,
        texts: HomeTexts.of(context),
      ),
    );
  }
}

class _HeroDelegate extends SliverPersistentHeaderDelegate {
  final double top;
  final VoidCallback openDrawer;
  final bool isGuest;
  final HomeTexts texts;

  _HeroDelegate({
    required this.top,
    required this.openDrawer,
    required this.isGuest,
    required this.texts,
  });

  static const _bar = 64.0;
  static const _pill = 52.0;

  @override
  double get maxExtent => top + 190;

  @override
  double get minExtent => top + _bar + 4;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    final scheme = Theme.of(context).colorScheme;
    final range = maxExtent - minExtent;
    final t = (shrinkOffset / range).clamp(0.0, 1.0);
    final e = AppMotion.emphasized.transform(t);

    // Search pill: below the greeting when open, inside the bar (between the buttons) when folded
    final pillTopOpen = top + _bar + 64;
    final pillTopFolded = top + (_bar - 46) / 2;
    final pillTop = lerpDouble(pillTopOpen, pillTopFolded, e)!;
    final pillHeight = lerpDouble(_pill, 46, e)!;
    final pillSide = lerpDouble(16, 70, e)!;

    return ClipRect(
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Frosted background that appears as the header folds
          Positioned.fill(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 20 * e, sigmaY: 20 * e),
              child: ColoredBox(
                color: Color.lerp(
                  Theme.of(context).scaffoldBackgroundColor,
                  scheme.surface.withValues(alpha: 0.86),
                  e,
                )!,
              ),
            ),
          ),
          // Hairline once folded
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Opacity(
              opacity: e,
              child: Container(height: 0.6, color: scheme.onSurface.withValues(alpha: 0.08)),
            ),
          ),

          // Top bar buttons
          PositionedDirectional(
            top: top + (_bar - 44) / 2,
            start: 14,
            child: _RoundButton(
              icon: Icons.menu_rounded,
              onTap: openDrawer,
            ),
          ),
          PositionedDirectional(
            top: top + (_bar - 44) / 2,
            end: 14,
            child: Row(
              children: [
                if (!isGuest)
                  Opacity(
                    opacity: 1 - e,
                    child: IgnorePointer(
                      ignoring: e > 0.5,
                      child: Transform.scale(
                        scale: 1 - 0.3 * e,
                        child: _RoundButton(
                          icon: Icons.chat_bubble_outline_rounded,
                          onTap: () => context.pushNamed(AppRouterEnum.chat.name),
                        ),
                      ),
                    ),
                  ),
                const SizedBox(width: 8),
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: scheme.surface,
                    shape: BoxShape.circle,
                    border: Border.all(color: scheme.onSurface.withValues(alpha: 0.07)),
                  ),
                  child: Center(
                    child: AppNotificationsWidget(
                      backgroundColor: Colors.transparent,
                      iconColor: scheme.onSurface,
                      isFilled: false,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Greeting, folds up and fades
          PositionedDirectional(
            top: top + _bar + 2 - 30 * e,
            start: 22,
            end: 22,
            child: Opacity(
              opacity: (1 - t * 1.8).clamp(0.0, 1.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _GreetingWave(text: texts.greeting(DateTime.now())),
                  const SizedBox(height: 2),
                  Text(
                    texts.subtitle,
                    style: TextStyle(
                      fontSize: 15,
                      color: scheme.onSurface.withValues(alpha: 0.6),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Search pill
          Positioned(
            top: pillTop,
            left: pillSide,
            right: pillSide,
            height: pillHeight,
            child: Consumer(
              builder: (context, ref, _) => _SearchPill(
                hint: texts.searchHint,
                elevation: 1 - e,
                onTap: () => ref.read(dashboardControllerProvider.notifier).toAdsSearch(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  bool shouldRebuild(covariant _HeroDelegate oldDelegate) =>
      oldDelegate.top != top || oldDelegate.isGuest != isGuest || oldDelegate.openDrawer != openDrawer;
}

/// The greeting's words rise one after another the first time the home opens.
class _GreetingWave extends StatefulWidget {
  final String text;

  const _GreetingWave({required this.text});

  @override
  State<_GreetingWave> createState() => _GreetingWaveState();
}

class _GreetingWaveState extends State<_GreetingWave> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 900))..forward();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final words = widget.text.split(' ');
    final style = TextStyle(
      fontSize: 30,
      fontWeight: FontWeight.w800,
      height: 1.25,
      color: Theme.of(context).colorScheme.onSurface,
    );
    return AnimatedBuilder(
      animation: _c,
      builder: (context, _) {
        return Wrap(
          spacing: 7,
          children: [
            for (var i = 0; i < words.length; i++)
              Builder(
                builder: (context) {
                  final start = i * 0.18;
                  final local = ((_c.value - start) / (1 - start)).clamp(0.0, 1.0);
                  final v = AppMotion.emphasizedDecelerate.transform(local);
                  return Opacity(
                    opacity: v,
                    child: Transform.translate(
                      offset: Offset(0, 14 * (1 - v)),
                      child: Transform.rotate(
                        angle: (1 - v) * -0.06,
                        child: Text(words[i], style: style),
                      ),
                    ),
                  );
                },
              ),
            // A small saffron spark lands after the last word
            Transform.scale(
              scale: AppMotion.softBack.transform(((_c.value - 0.6) / 0.4).clamp(0.0, 1.0)),
              child: Padding(
                padding: const EdgeInsets.only(top: 10),
                child: Transform.rotate(
                  angle: _c.value * math.pi,
                  child: Icon(Icons.auto_awesome_rounded, size: 20, color: Theme.of(context).colorScheme.tertiary),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _SearchPill extends StatelessWidget {
  final String hint;
  final double elevation;
  final VoidCallback onTap;

  const _SearchPill({
    required this.hint,
    required this.elevation,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return AppPressable(
      onTap: onTap,
      pressedScale: 0.98,
      child: Container(
        decoration: BoxDecoration(
          color: scheme.surface,
          borderRadius: BorderRadius.circular(40),
          border: Border.all(color: scheme.onSurface.withValues(alpha: 0.08)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06 * elevation),
              blurRadius: 24,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        padding: const EdgeInsetsDirectional.only(start: 16, end: 6),
        child: Row(
          children: [
            Icon(Icons.search_rounded, color: scheme.onSurface.withValues(alpha: 0.6)),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                hint,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: 14.5, color: scheme.onSurface.withValues(alpha: 0.45)),
              ),
            ),
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(color: scheme.primary, shape: BoxShape.circle),
              child: Icon(Icons.tune_rounded, size: 18, color: scheme.onPrimary),
            ),
          ],
        ),
      ),
    );
  }
}

class _RoundButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _RoundButton({
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return AppPressable(
      onTap: onTap,
      pressedScale: 0.9,
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: scheme.surface,
          shape: BoxShape.circle,
          border: Border.all(color: scheme.onSurface.withValues(alpha: 0.07)),
        ),
        child: Icon(icon, size: 22, color: scheme.onSurface),
      ),
    );
  }
}
