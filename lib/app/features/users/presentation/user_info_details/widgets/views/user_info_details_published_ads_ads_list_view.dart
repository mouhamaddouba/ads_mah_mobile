import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/motion/app_motion.dart';
import 'package:ads_mah_mobile/app/core/motion/app_pressable.dart';
import 'package:ads_mah_mobile/app/core/motion/app_settle_in.dart';
import 'package:ads_mah_mobile/app/core/utils/app_format_utils.dart';
import 'package:ads_mah_mobile/app/features/ads/core/values/enums/ad_boost_enum.dart';
import 'package:ads_mah_mobile/app/features/ads/domain/entities/ad.dart';
import 'package:ads_mah_mobile/app/features/ads/domain/entities/ad_boost.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ads/routing/ads_routing.dart';
import 'package:ads_mah_mobile/app/features/users/presentation/user_info_details/providers/user_info_details_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../values/user_info_details_texts.dart';

enum _Sort { newest, cheapest, priciest }

/// The seller's ads: a quiet search field, three sort chips, and cards that settle in one after
/// the other (they re-settle whenever the search or the sort changes the list).
class UserInfoDetailsPublishedAdsAdsListView extends HookConsumerWidget {
  const UserInfoDetailsPublishedAdsAdsListView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final scheme = Theme.of(context).colorScheme;
    final texts = UserInfoDetailsTexts.of(context);
    final publishedAds = ref.watch(
          userInfoDetailsControllerProvider.select(
            (value) => value.user.postedAds,
          ),
        ) ??
        const <Ad>[];

    final query = useState('');
    final sort = useState(_Sort.newest);

    if (publishedAds.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 40),
        child: Column(
          children: [
            Icon(Icons.inventory_2_outlined, size: 40, color: scheme.onSurface.withValues(alpha: 0.25)),
            const SizedBox(height: 10),
            Text(texts.noAds, style: TextStyle(color: scheme.onSurface.withValues(alpha: 0.5), fontSize: 14)),
          ],
        ),
      );
    }

    final q = query.value.trim();
    final ads = publishedAds.where((ad) => q.isEmpty || (ad.title ?? '').contains(q)).toList();
    switch (sort.value) {
      case _Sort.newest:
        ads.sort((a, b) => (b.publishedAt ?? DateTime(0)).compareTo(a.publishedAt ?? DateTime(0)));
      case _Sort.cheapest:
        ads.sort((a, b) => (a.price ?? 1 << 62).compareTo(b.price ?? 1 << 62));
      case _Sort.priciest:
        ads.sort((a, b) => (b.price ?? -1).compareTo(a.price ?? -1));
    }

    final showTools = publishedAds.length > 2;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (showTools) ...[
          // Search
          Container(
            height: 46,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            decoration: BoxDecoration(
              color: scheme.surface,
              borderRadius: BorderRadius.circular(23),
              border: Border.all(color: scheme.onSurface.withValues(alpha: 0.07)),
            ),
            child: Row(
              children: [
                Icon(Icons.search_rounded, size: 20, color: scheme.onSurface.withValues(alpha: 0.45)),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    onChanged: (value) => query.value = value,
                    style: TextStyle(fontSize: 14.5, color: scheme.onSurface),
                    decoration: InputDecoration(
                      isDense: true,
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      filled: false,
                      contentPadding: EdgeInsets.zero,
                      hintText: texts.searchHint,
                      hintStyle: TextStyle(fontSize: 14.5, color: scheme.onSurface.withValues(alpha: 0.4)),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          // Sort
          Row(
            children: [
              for (final option in _Sort.values) ...[
                _SortChip(
                  label: switch (option) {
                    _Sort.newest => texts.newest,
                    _Sort.cheapest => texts.cheapest,
                    _Sort.priciest => texts.priciest,
                  },
                  selected: sort.value == option,
                  onTap: () => sort.value = option,
                ),
                const SizedBox(width: 8),
              ],
            ],
          ),
          const SizedBox(height: 14),
        ],
        if (ads.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 28),
            child: Text(
              texts.noMatches,
              textAlign: TextAlign.center,
              style: TextStyle(color: scheme.onSurface.withValues(alpha: 0.5), fontSize: 14),
            ),
          ),
        for (var i = 0; i < ads.length; i++)
          Padding(
            key: ValueKey('${ads[i].id}-${sort.value}-$q'),
            padding: const EdgeInsets.only(bottom: 12),
            child: AppSettleIn(
              index: i,
              child: _PublishedAdCard(ad: ads[i]),
            ),
          ),
      ],
    );
  }
}

class _SortChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _SortChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return AppPressable(
      onTap: onTap,
      child: AnimatedContainer(
        duration: AppMotion.medium,
        curve: AppMotion.emphasized,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
        decoration: BoxDecoration(
          color: selected ? scheme.onSurface : scheme.surface,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: selected ? scheme.onSurface : scheme.onSurface.withValues(alpha: 0.10)),
        ),
        child: AnimatedDefaultTextStyle(
          duration: AppMotion.quick,
          style: TextStyle(
            fontFamily: DefaultTextStyle.of(context).style.fontFamily,
            fontSize: 13,
            height: 1.2,
            fontWeight: FontWeight.w700,
            color: selected ? scheme.surface : scheme.onSurface.withValues(alpha: 0.7),
          ),
          child: Text(label),
        ),
      ),
    );
  }
}

class _PublishedAdCard extends StatelessWidget {
  final Ad ad;

  const _PublishedAdCard({
    required this.ad,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final cover = ad.images?.firstOrNull?.uri ?? '';
    final price = ad.price;
    final boosts = {for (final boost in ad.boosts ?? const <AdBoost>[]) boost.type};
    final muted = scheme.onSurface.withValues(alpha: 0.55);
    final meta = [
      if ((ad.address ?? '').isNotEmpty) ad.address!,
      if ((ad.formattedPublishedAt ?? '').isNotEmpty) ad.formattedPublishedAt!,
    ].join('  ·  ');

    return AppPressable(
      onTap: ad.id == null ? null : () => context.adsToAdDetails(adId: ad.id!),
      pressedScale: 0.98,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: scheme.surface,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: scheme.onSurface.withValues(alpha: 0.07)),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: SizedBox(
                width: 96,
                height: 96,
                child: AppImageWidget(path: cover, width: 96, height: 96, fit: BoxFit.cover, isPadding: false),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (boosts.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 4),
                      child: Row(
                        children: [
                          for (final type in AdBoostTypeEnum.values.where(boosts.contains))
                            Padding(
                              padding: const EdgeInsetsDirectional.only(end: 6),
                              child: _BoostDot(type: type),
                            ),
                        ],
                      ),
                    ),
                  Text(
                    ad.title ?? '',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.w800, color: scheme.onSurface, height: 1.4),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    price == null ? context.localization.freeGiveAway : '${AppFormatUtils.formatPrice(price: price)} ${context.localization.sp}',
                    maxLines: 1,
                    style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.w800, color: scheme.primary, height: 1.3),
                  ),
                  if (meta.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text(meta, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 12, color: muted, height: 1.3)),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BoostDot extends StatelessWidget {
  final AdBoostTypeEnum type;

  const _BoostDot({
    required this.type,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final (Color color, String label) = switch (type) {
      AdBoostTypeEnum.special => (scheme.tertiary, context.localization.special),
      AdBoostTypeEnum.prioritized => (scheme.primary, context.localization.prioritized),
      AdBoostTypeEnum.urgent => (const Color(0xFFE0475B), context.localization.urgent),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(color: color.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(10)),
      child: Text(label, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: color, height: 1.3)),
    );
  }
}
