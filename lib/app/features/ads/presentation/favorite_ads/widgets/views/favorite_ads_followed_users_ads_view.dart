import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/motion/app_pressable.dart';
import 'package:ads_mah_mobile/app/core/motion/app_settle_in.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ads/providers/ads_controller_provider.dart';
import 'package:ads_mah_mobile/app/features/users/presentation/users_info/providers/users_info_controller_provider.dart';
import 'package:ads_mah_mobile/app/features/users/presentation/users_info/widgets/user_initials_avatar_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/favorite_ads_controller_provider.dart';
import '../favorite_ads_hint_widget.dart';
import 'favorite_ads_followed_users_ads_list_view.dart';
import 'favorite_ads_followed_users_ads_users_view.dart';

/// Ads of the people you follow: a strip of their avatars (tap one for their profile, the last
/// bubble manages the list), then their latest ads.
class FavoriteAdsFollowedUsersAdsView extends ConsumerWidget {
  const FavoriteAdsFollowedUsersAdsView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final scheme = Theme.of(context).colorScheme;
    final followedUsers = ref.watch(favoriteAdsControllerProvider.select((value) => value.followedUsers));

    Future<void> manage() async {
      final adsController = ref.read(adsControllerProvider.notifier);
      await context.showAlertDialog<void>(
        dialogTypeEnum: DialogTypeEnum.neutral,
        onClose: () {},
        content: FavoriteAdsFollowedUsersAdsUsersView(
          adsController: adsController,
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (followedUsers.isNotEmpty) ...[
          SizedBox(
            height: 92,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              itemCount: followedUsers.length + 1,
              separatorBuilder: (context, index) => const SizedBox(width: 14),
              itemBuilder: (context, index) {
                if (index == followedUsers.length) {
                  return AppSettleIn(
                    index: index,
                    offsetX: 16,
                    offsetY: 0,
                    child: _Bubble(
                      label: context.localization.showFollowedUsers,
                      onTap: manage,
                      child: Container(
                        width: 58,
                        height: 58,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: scheme.onSurface.withValues(alpha: 0.05),
                          border: Border.all(color: scheme.onSurface.withValues(alpha: 0.08)),
                        ),
                        child: Icon(Icons.more_horiz_rounded, color: scheme.onSurface.withValues(alpha: 0.6)),
                      ),
                    ),
                  );
                }
                final user = followedUsers[index];
                return AppSettleIn(
                  index: index,
                  offsetX: 16,
                  offsetY: 0,
                  child: _Bubble(
                    label: user.username ?? '',
                    onTap: () => ref.read(usersInfoControllerProvider.notifier).toUserDetails(userId: user.id ?? -1),
                    child: UserInitialsAvatarWidget(
                      name: user.username,
                      pictureUri: user.profilePictureUri,
                      size: 58,
                      withRing: true,
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 14),
        ],
        FavoriteAdsHintWidget(
          text: context.localization.ifAnAdIsNoLongerActiveItWillAutomaticallyDisappearFromYourFavorites,
        ),
        const SizedBox(height: 16),
        const FavoriteAdsFollowedUsersAdsListView(),
      ],
    );
  }
}

class _Bubble extends StatelessWidget {
  final Widget child;
  final String label;
  final VoidCallback onTap;

  const _Bubble({
    required this.child,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return AppPressable(
      onTap: onTap,
      pressedScale: 0.92,
      child: SizedBox(
        width: 66,
        child: Column(
          children: [
            child,
            const SizedBox(height: 6),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 11.5, height: 1.2, fontWeight: FontWeight.w600, color: scheme.onSurface.withValues(alpha: 0.7)),
            ),
          ],
        ),
      ),
    );
  }
}
