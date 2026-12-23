import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/motion/app_pressable.dart';
import 'package:ads_mah_mobile/app/core/motion/app_scroll_reveal.dart';
import 'package:ads_mah_mobile/app/core/motion/app_settle_in.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:flutter/material.dart';

import '../../../../domain/entities/ad.dart';
import '../../routing/ad_details_routing.dart';
import '../../values/ad_details_texts.dart';
import 'ad_details_section_title_view.dart';

/// "Ads that might catch your interest" as a horizontal shelf of small cards that slide in one
/// after the other when the shelf scrolls into view.
class AdDetailsRelevantAdsView extends StatelessWidget {
  final List<Ad> ads;

  const AdDetailsRelevantAdsView({
    super.key,
    required this.ads,
  });

  static const _cardWidth = 172.0;

  @override
  Widget build(BuildContext context) {
    if (ads.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: AdDetailsSectionTitleView(
            title: context.localization.adsThatMightCatchYourInterest,
            icon: Icons.auto_awesome_motion_rounded,
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 236,
          child: AppScrollReveal(
            builder: (context, revealed) => ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
              clipBehavior: Clip.none,
              physics: const BouncingScrollPhysics(),
              itemCount: ads.length,
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemBuilder: (context, index) {
                final card = _RelevantAdCard(ad: ads[index], width: _cardWidth);
                if (!revealed) return Opacity(opacity: 0, child: card);
                return AppSettleIn(index: index, offsetY: 0, offsetX: 40.0 + index * 14, blur: 4, duration: const Duration(milliseconds: 640), child: card);
              },
            ),
          ),
        ),
      ],
    );
  }
}

class _RelevantAdCard extends StatelessWidget {
  final Ad ad;
  final double width;

  const _RelevantAdCard({
    required this.ad,
    required this.width,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final texts = AdDetailsTexts.of(context);
    final cover = ad.images?.firstOrNull?.uri ?? '';
    final price = ad.price;

    return AppPressable(
      onTap: ad.id == null ? null : () => context.adDetailsToAdDetails(adId: ad.id!),
      child: Container(
        width: width,
        decoration: BoxDecoration(
          color: scheme.surface,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: scheme.onSurface.withValues(alpha: 0.07)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 128,
              width: width,
              child: AppImageWidget(
                path: cover,
                width: width,
                height: 128,
                fit: BoxFit.cover,
                isPadding: false,
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 0),
              child: Text(
                ad.title ?? '',
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w700, color: scheme.onSurface, height: 1.4),
              ),
            ),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
              child: Text(
                price == null ? context.localization.freeGiveAway : '${texts.compactPrice(price)} ${context.localization.sp}',
                maxLines: 1,
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: scheme.primary),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
