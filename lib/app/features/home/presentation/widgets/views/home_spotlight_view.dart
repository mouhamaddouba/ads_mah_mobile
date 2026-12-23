import 'dart:math' as math;

import 'package:ads_mah_mobile/app/core/motion/app_motion.dart';
import 'package:ads_mah_mobile/app/core/motion/app_pressable.dart';
import 'package:ads_mah_mobile/app/core/utils/app_format_utils.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/features/ads/domain/entities/ad.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ads/routing/ads_routing.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:flutter/material.dart';

import '../../values/home_texts.dart';

/// "Today's spotlight": promoted ads on a turning carousel. Cards rotate around a vertical axis
/// as they leave the center, the center card's cover drifts against the swipe (parallax), and a
/// row of thin progress pills keeps time underneath.
class HomeSpotlightView extends StatefulWidget {
  final List<Ad> ads;

  const HomeSpotlightView({
    super.key,
    required this.ads,
  });

  @override
  State<HomeSpotlightView> createState() => _HomeSpotlightViewState();
}

class _HomeSpotlightViewState extends State<HomeSpotlightView> {
  late final PageController _controller = PageController(viewportFraction: 0.8);
  double _page = 0;

  @override
  void initState() {
    super.initState();
    _controller.addListener(() {
      if (_controller.hasClients && _controller.page != null) {
        setState(() => _page = _controller.page!);
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final texts = HomeTexts.of(context);
    if (widget.ads.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22),
          child: Row(
            children: [
              Icon(Icons.auto_awesome_rounded, size: 20, color: scheme.tertiary),
              const SizedBox(width: 6),
              Text(texts.spotlight, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  texts.spotlightHint,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 12.5, color: scheme.onSurface.withValues(alpha: 0.5)),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 300,
          child: PageView.builder(
            controller: _controller,
            physics: const BouncingScrollPhysics(),
            itemCount: widget.ads.length,
            itemBuilder: (context, index) {
              final delta = (index - _page).clamp(-1.5, 1.5);
              final abs = delta.abs();
              final rtl = Directionality.of(context) == TextDirection.rtl;
              final angle = delta * 0.32 * (rtl ? 1 : -1);
              return Transform(
                alignment: Alignment.center,
                transform: Matrix4.identity()
                  ..setEntry(3, 2, 0.0012)
                  ..rotateY(angle)
                  ..scaleByDouble(1 - 0.08 * abs, 1 - 0.08 * abs, 1, 1),
                child: Opacity(
                  opacity: (1 - 0.35 * abs).clamp(0.0, 1.0),
                  child: _SpotlightCard(
                    ad: widget.ads[index],
                    parallax: delta * (rtl ? -1 : 1),
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 12),
        Center(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (var i = 0; i < widget.ads.length; i++)
                Builder(
                  builder: (context) {
                    final closeness = (1 - (i - _page).abs()).clamp(0.0, 1.0);
                    return Container(
                      margin: const EdgeInsets.symmetric(horizontal: 3),
                      width: 6 + 18 * closeness,
                      height: 6,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(3),
                        color: Color.lerp(scheme.onSurface.withValues(alpha: 0.15), scheme.primary, closeness),
                      ),
                    );
                  },
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SpotlightCard extends StatelessWidget {
  final Ad ad;
  final double parallax;

  const _SpotlightCard({
    required this.ad,
    required this.parallax,
  });

  @override
  Widget build(BuildContext context) {
    final uri = ad.images?.firstOrNull?.uri ?? 'cover:${ad.category?.parent?.id ?? ad.category?.id ?? 0}:${ad.id ?? 0}';
    final price = ad.price;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: AppPressable(
        onTap: ad.id == null ? null : () => context.adsToAdDetails(adId: ad.id!),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(30),
          child: Stack(
            fit: StackFit.expand,
            children: [
              // Cover, wider than the card so it can drift (parallax)
              LayoutBuilder(
                builder: (context, c) => OverflowBox(
                  maxWidth: c.maxWidth * 1.3,
                  child: Transform.translate(
                    offset: Offset(parallax * c.maxWidth * 0.18, 0),
                    child: AppImageWidget(
                      path: uri,
                      width: c.maxWidth * 1.3,
                      height: c.maxHeight,
                      fit: BoxFit.cover,
                      disablePreview: true,
                    ),
                  ),
                ),
              ),
              // Ink gradient for the text
              const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    stops: [0.35, 1],
                    colors: [Colors.transparent, Color(0xCC14130F)],
                  ),
                ),
              ),
              PositionedDirectional(
                top: 14,
                start: 14,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.tertiary,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.auto_awesome_rounded, size: 13, color: Colors.white),
                      const SizedBox(width: 4),
                      Text(
                        context.localization.special,
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 12, height: 1.2),
                      ),
                    ],
                  ),
                ),
              ),
              PositionedDirectional(
                start: 18,
                end: 18,
                bottom: 18,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      ad.title ?? '',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(color: Colors.white, fontSize: 19, fontWeight: FontWeight.w800, height: 1.3),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Text(
                          price == null ? context.localization.freeGiveAway : '${AppFormatUtils.formatPrice(price: price)} ${context.localization.sp}',
                          style: const TextStyle(color: Color(0xFFFFE2B8), fontSize: 15, fontWeight: FontWeight.w800),
                        ),
                        const Spacer(),
                        if (ad.address != null)
                          Flexible(
                            child: Text(
                              ad.address!,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(color: Colors.white.withValues(alpha: 0.75), fontSize: 12),
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
              // A slow shine sweeping across the center card
              if (parallax.abs() < 0.05) const _Shine(),
            ],
          ),
        ),
      ),
    );
  }
}

class _Shine extends StatefulWidget {
  const _Shine();

  @override
  State<_Shine> createState() => _ShineState();
}

class _ShineState extends State<_Shine> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 3800))..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: AnimatedBuilder(
        animation: _c,
        builder: (context, _) {
          // Sweep during the first 30% of the cycle, rest otherwise
          final p = (_c.value / 0.3).clamp(0.0, 1.0);
          if (p >= 1 || p <= 0) return const SizedBox.shrink();
          final x = -1.6 + 3.2 * AppMotion.emphasized.transform(p);
          return DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment(x - 0.4, -1),
                end: Alignment(x + 0.4, 1),
                colors: [Colors.white.withValues(alpha: 0), Colors.white.withValues(alpha: 0.22), Colors.white.withValues(alpha: 0)],
                transform: GradientRotation(math.pi / 14),
              ),
            ),
          );
        },
      ),
    );
  }
}
