import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/motion/app_pressable.dart';
import 'package:ads_mah_mobile/app/features/users/domain/entities/user_info.dart';
import 'package:ads_mah_mobile/app/features/users/presentation/extensions/user_info_extensions.dart';
import 'package:ads_mah_mobile/app/features/users/presentation/users_info/providers/users_info_controller_provider.dart';
import 'package:ads_mah_mobile/app/features/users/presentation/users_info/widgets/user_initials_avatar_widget.dart';
import 'package:ads_mah_mobile/app/features/users/presentation/users_info/widgets/user_rating_stars_widget.dart';
import 'package:ads_mah_mobile/app/features/users/presentation/users_info/widgets/views/user_info_follow_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../values/ad_details_texts.dart';
import 'ad_details_section_title_view.dart';

/// Seller card: gradient initials avatar, rating stars, member since, follow and a way to the
/// seller's profile. Tapping the card opens the profile.
class AdDetailsSellerView extends ConsumerWidget {
  final UserInfo user;
  final bool isCurrentUser;
  final int? currentUserId;

  const AdDetailsSellerView({
    super.key,
    required this.user,
    required this.isCurrentUser,
    required this.currentUserId,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final scheme = Theme.of(context).colorScheme;
    final texts = AdDetailsTexts.of(context);
    final muted = scheme.onSurface.withValues(alpha: 0.55);

    final rating = (user.aggregateRating ?? 0).toDouble();
    final reviewsCount = user.reviews?.length ?? 0;
    final isOnline = isCurrentUser || ((user.isOnlineVisibilityActivated ?? true) && (user.isOnlineByLastSeenAt ?? false));
    final lastSeen = user.lastSeenSince(ref: ref);

    void openProfile() => ref.read(usersInfoControllerProvider.notifier).toUserDetails(userId: user.id ?? -1);

    final facts = <String>[
      if ((user.memberSince ?? '').isNotEmpty) '${context.localization.memberSince} ${user.memberSince}',
      if ((user.postedAdCount ?? 0) > 0) '${user.postedAdCount} ${texts.publishedAds}',
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AdDetailsSectionTitleView(title: texts.seller, icon: Icons.storefront_rounded),
        const SizedBox(height: 12),
        AppPressable(
          onTap: openProfile,
          pressedScale: 0.985,
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: scheme.surface,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: scheme.onSurface.withValues(alpha: 0.07)),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    UserInitialsAvatarWidget(
                      name: user.username,
                      pictureUri: user.profilePictureUri,
                      size: 56,
                      isOnline: isOnline,
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            user.username ?? context.localization.username,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: scheme.onSurface, height: 1.3),
                          ),
                          const SizedBox(height: 3),
                          Row(
                            children: [
                              if (rating > 0) ...[
                                UserRatingStarsWidget(rating: rating),
                                const SizedBox(width: 6),
                                Text(
                                  '${rating.toStringAsFixed(0)} ($reviewsCount)',
                                  style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700, color: muted),
                                ),
                              ] else
                                Text(texts.noRatingYet, style: TextStyle(fontSize: 12.5, color: muted)),
                            ],
                          ),
                          if (facts.isNotEmpty) ...[
                            const SizedBox(height: 3),
                            Text(
                              facts.join('  ·  '),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(fontSize: 12.5, color: muted, height: 1.3),
                            ),
                          ],
                        ],
                      ),
                    ),
                    Icon(Icons.chevron_right_rounded, color: scheme.onSurface.withValues(alpha: 0.3)),
                  ],
                ),
                if (!isCurrentUser) ...[
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            Container(
                              width: 7,
                              height: 7,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: isOnline ? const Color(0xFF3DBE7A) : scheme.onSurface.withValues(alpha: 0.25),
                              ),
                            ),
                            const SizedBox(width: 7),
                            Flexible(
                              child: Text(
                                isOnline ? context.localization.online : '${context.localization.lastSeenSince} ${lastSeen ?? ''}',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(fontSize: 12.5, color: muted, fontWeight: FontWeight.w600),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 10),
                      UserInfoFollowButtonWidget(
                        userInfo: user,
                        currentUserId: currentUserId ?? -1,
                        height: 38,
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}
