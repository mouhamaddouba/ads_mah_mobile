import 'dart:math' as math;
import 'dart:ui';

import 'package:ads_mah_mobile/app/core/motion/app_motion.dart';
import 'package:ads_mah_mobile/app/core/motion/app_pill_page_indicator.dart';
import 'package:ads_mah_mobile/app/core/motion/app_pressable.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_generative_cover_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:ads_mah_mobile/app/routing/app_router_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../domain/entities/ad_image.dart';
import '../../providers/ad_details_controller_provider.dart';
import 'ad_details_ad_images_favorite_view.dart';

/// Pinned, stretchy cover header of the ad details page.
///
/// - Pull down past the top: the cover stretches with the finger.
/// - Scroll up: the cover moves at half speed (parallax), dims, and a frosted bar with the title
///   condenses in its place.
/// - Swipe the photos: each photo drifts inside its frame slower than the frame itself, and the
///   pills underneath morph with the drag.
class AdDetailsHeaderDelegate extends SliverPersistentHeaderDelegate {
  final double topPadding;
  final double expandedHeight;

  AdDetailsHeaderDelegate({
    required this.topPadding,
    required this.expandedHeight,
  });

  static const barHeight = 56.0;

  @override
  double get minExtent => topPadding + barHeight;

  @override
  double get maxExtent => math.max(expandedHeight, minExtent + 1);

  @override
  OverScrollHeaderStretchConfiguration get stretchConfiguration => OverScrollHeaderStretchConfiguration(stretchTriggerOffset: 10000);

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return AdDetailsAdImagesView(
      shrinkOffset: shrinkOffset,
      minExtent: minExtent,
      maxExtent: maxExtent,
      topPadding: topPadding,
    );
  }

  @override
  bool shouldRebuild(covariant AdDetailsHeaderDelegate oldDelegate) =>
      oldDelegate.topPadding != topPadding || oldDelegate.expandedHeight != expandedHeight;
}

class AdDetailsAdImagesView extends HookConsumerWidget {
  final double shrinkOffset;
  final double minExtent;
  final double maxExtent;
  final double topPadding;

  const AdDetailsAdImagesView({
    super.key,
    required this.shrinkOffset,
    required this.minExtent,
    required this.maxExtent,
    required this.topPadding,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final scheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final paper = Theme.of(context).scaffoldBackgroundColor;

    final isLoading = ref.watch(
      adDetailsControllerProvider.select(
        (value) => value.isLoadingAdDetailsViewModel,
      ),
    );

    final viewModel = ref.watch(
      adDetailsControllerProvider.select(
        (value) => value.viewModel,
      ),
    );

    final currentUser = ref.watch(
      adDetailsControllerProvider.select(
        (value) => value.currentUser,
      ),
    );

    final ad = viewModel.data;
    final isCurrentUserAd = ad.user?.id != null && ad.user?.id == currentUser?.id;
    final imagesUrls = (ad.images ?? const <AdImage>[]).map((AdImage image) => image.uri ?? '').where((uri) => uri.isNotEmpty).toList();
    final look = AppCategoryLook.forTitle(ad.category?.title, fallbackId: ad.category?.id);

    final pageController = usePageController();
    final heroTags = useMemoized(() => List.generate(12, (i) => Object()), const []);

    // 0 expanded .. 1 collapsed
    final collapse = (shrinkOffset / (maxExtent - minExtent)).clamp(0.0, 1.0);
    final barT = Curves.easeOut.transform(((collapse - 0.62) / 0.38).clamp(0.0, 1.0));
    final rtl = Directionality.of(context) == TextDirection.rtl;

    return LayoutBuilder(
      builder: (context, constraints) {
        final height = constraints.maxHeight;
        final width = constraints.maxWidth;
        final stretch = math.max(0.0, height - maxExtent);
        final coverHeight = maxExtent + stretch;

        return Stack(
          fit: StackFit.expand,
          children: [
            // Cover with parallax
            ClipRect(
              child: OverflowBox(
                alignment: Alignment.topCenter,
                minHeight: coverHeight,
                maxHeight: coverHeight,
                child: Transform.translate(
                  offset: Offset(0, -shrinkOffset * 0.5),
                  child: SizedBox(
                    height: coverHeight,
                    width: width,
                    child: isLoading
                        ? _CoverPlaceholder(color: look.from)
                        : imagesUrls.isEmpty
                            ? AppGenerativeCoverWidget(look: look, seed: ad.id ?? 0, height: coverHeight, width: width)
                            : PageView.builder(
                                controller: pageController,
                                itemCount: imagesUrls.length,
                                itemBuilder: (context, index) => AnimatedBuilder(
                                  animation: pageController,
                                  builder: (context, child) {
                                    final page = pageController.hasClients && pageController.position.hasContentDimensions
                                        ? pageController.page ?? 0
                                        : 0.0;
                                    final delta = page - index;
                                    return ClipRect(
                                      child: Transform.translate(
                                        offset: Offset(delta * width * 0.38 * (rtl ? -1 : 1), 0),
                                        child: Transform.scale(
                                          scale: 1 + 0.08 * delta.abs().clamp(0.0, 1.0),
                                          child: child,
                                        ),
                                      ),
                                    );
                                  },
                                  child: AppImageWidget(
                                    path: imagesUrls[index],
                                    pathsToPreview: imagesUrls,
                                    selectedIndex: index,
                                    tag: heroTags[index % heroTags.length],
                                    width: width,
                                    height: coverHeight,
                                    fit: BoxFit.cover,
                                    disablePreview: false,
                                    isPadding: false,
                                  ),
                                ),
                              ),
                  ),
                ),
              ),
            ),

            // Top scrim for the status bar and the round buttons
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: topPadding + 96,
              child: IgnorePointer(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Colors.black.withValues(alpha: 0.26), Colors.black.withValues(alpha: 0)],
                    ),
                  ),
                ),
              ),
            ),

            // Dim as it collapses
            if (collapse > 0.01)
              Positioned.fill(
                child: IgnorePointer(
                  child: ColoredBox(color: Colors.black.withValues(alpha: 0.30 * collapse)),
                ),
              ),

            // Morphing pills
            if (!isLoading && imagesUrls.length > 1)
              Positioned(
                left: 0,
                right: 0,
                bottom: 42,
                child: IgnorePointer(
                  child: Opacity(
                    opacity: (1 - collapse * 2.2).clamp(0.0, 1.0),
                    child: Center(
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.16),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: AppPillPageIndicator(
                          controller: pageController,
                          count: imagesUrls.length,
                        ),
                      ),
                    ),
                  ),
                ),
              ),

            // Paper lip: the page seems to slide over the cover
            Positioned(
              left: 0,
              right: 0,
              bottom: -1,
              height: 29,
              child: IgnorePointer(
                child: Opacity(
                  opacity: (1 - barT).clamp(0.0, 1.0),
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: paper,
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
                    ),
                  ),
                ),
              ),
            ),

            // Frosted collapsed bar
            if (barT > 0)
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                height: minExtent,
                child: Opacity(
                  opacity: barT,
                  child: ClipRect(
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 20 * barT, sigmaY: 20 * barT),
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: paper.withValues(alpha: isDark ? 0.80 : 0.86),
                          border: Border(bottom: BorderSide(color: scheme.onSurface.withValues(alpha: 0.07 * barT))),
                        ),
                        child: Padding(
                          padding: EdgeInsets.only(top: topPadding),
                          child: Center(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 104),
                              child: Transform.translate(
                                offset: Offset(0, 8 * (1 - barT)),
                                child: Text(
                                  ad.title ?? '',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: scheme.onSurface),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),

            // Back
            PositionedDirectional(
              top: topPadding + 8,
              start: 14,
              child: AdDetailsGlassCircleButton(
                t: barT,
                icon: Icons.arrow_back_ios_new_rounded,
                onTap: () => ref.read(goRouterProvider).pop(),
              ),
            ),

            // Favorites count
            if (!isLoading && !isCurrentUserAd)
              PositionedDirectional(
                top: topPadding + 8,
                end: 14,
                child: AdDetailsAdImagesFavoriteView(glassT: barT),
              ),
          ],
        );
      },
    );
  }
}

/// Round frosted button that reads on a photo and turns into a plain surface button once the
/// header has collapsed into the bar.
class AdDetailsGlassCircleButton extends StatelessWidget {
  final double t;
  final IconData icon;
  final VoidCallback onTap;

  const AdDetailsGlassCircleButton({
    super.key,
    required this.t,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return AppPressable(
      onTap: onTap,
      pressedScale: 0.9,
      child: ClipOval(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
          child: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Color.lerp(Colors.black.withValues(alpha: 0.22), scheme.onSurface.withValues(alpha: 0.06), t),
              border: Border.all(color: Color.lerp(Colors.white.withValues(alpha: 0.25), Colors.transparent, t)!),
            ),
            child: Icon(
              icon,
              size: 17,
              color: Color.lerp(Colors.white, scheme.onSurface, t),
            ),
          ),
        ),
      ),
    );
  }
}

/// Calm loading state of the cover: the category colors breathing slowly.
class _CoverPlaceholder extends StatefulWidget {
  final Color color;

  const _CoverPlaceholder({
    required this.color,
  });

  @override
  State<_CoverPlaceholder> createState() => _CoverPlaceholderState();
}

class _CoverPlaceholderState extends State<_CoverPlaceholder> with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1400),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final base = Theme.of(context).colorScheme.secondary;
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) => ColoredBox(
        color: Color.lerp(base, widget.color.withValues(alpha: 0.6), AppMotion.standard.transform(_controller.value) * 0.5)!,
      ),
    );
  }
}
