import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/features/users/presentation/extensions/user_info_extensions.dart';
import 'package:ads_mah_mobile/app/features/users/presentation/users_info/widgets/user_initials_avatar_widget.dart';
import 'package:ads_mah_mobile/app/features/users/presentation/users_info/widgets/user_rating_stars_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../domain/entities/ad.dart';
import '../../../ad_details/values/ad_details_texts.dart';

/// Who you are writing to, and about which ad: the ad as a small ticket, the seller under it.
class AdContactSellerView extends ConsumerWidget {
  final Ad ad;

  const AdContactSellerView({
    super.key,
    required this.ad,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final scheme = Theme.of(context).colorScheme;
    final texts = AdDetailsTexts.of(context);
    final user = ad.user;
    final muted = scheme.onSurface.withValues(alpha: 0.55);
    final price = ad.price;
    final rating = (user?.aggregateRating ?? 0).toDouble();
    final isOnline = (user?.isOnlineVisibilityActivated ?? true) && (user?.isOnlineByLastSeenAt ?? false);
    final lastSeen = user?.lastSeenSince(ref: ref);

    return Container(
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: scheme.onSurface.withValues(alpha: 0.07)),
      ),
      child: Column(
        children: [
          // The ad
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: SizedBox(
                    width: 64,
                    height: 64,
                    child: AppImageWidget(
                      path: ad.images?.firstOrNull?.uri ?? '',
                      width: 64,
                      height: 64,
                      fit: BoxFit.cover,
                      isPadding: false,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(texts.aboutThisAd, style: TextStyle(fontSize: 12, color: muted, height: 1.3)),
                      Text(
                        ad.title ?? '',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: scheme.onSurface, height: 1.4),
                      ),
                      Text(
                        price == null ? context.localization.freeGiveAway : '${texts.compactPrice(price)} ${context.localization.sp}',
                        style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w800, color: scheme.primary, height: 1.3),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Perforation between the ticket and the seller
          Row(
            children: List.generate(
              28,
              (i) => Expanded(
                child: Container(
                  height: 1,
                  margin: const EdgeInsets.symmetric(horizontal: 2),
                  color: i.isEven ? scheme.onSurface.withValues(alpha: 0.10) : Colors.transparent,
                ),
              ),
            ),
          ),

          // The seller
          if (user != null)
            Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  UserInitialsAvatarWidget(
                    name: user.username,
                    pictureUri: user.profilePictureUri,
                    size: 46,
                    isOnline: isOnline,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          user.username ?? '',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: scheme.onSurface, height: 1.3),
                        ),
                        const SizedBox(height: 2),
                        Row(
                          children: [
                            if (rating > 0) ...[
                              UserRatingStarsWidget(rating: rating, size: 13),
                              const SizedBox(width: 8),
                            ],
                            Flexible(
                              child: Text(
                                isOnline ? context.localization.online : '${context.localization.lastSeenSince} ${lastSeen ?? ''}',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(fontSize: 12, color: muted),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
