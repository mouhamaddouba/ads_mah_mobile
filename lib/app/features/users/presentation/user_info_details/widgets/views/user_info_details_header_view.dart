import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/motion/app_count_up_text.dart';
import 'package:ads_mah_mobile/app/core/motion/app_orbit_loader.dart';
import 'package:ads_mah_mobile/app/core/motion/app_settle_in.dart';
import 'package:ads_mah_mobile/app/features/users/presentation/extensions/user_info_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../users_info/widgets/user_initials_avatar_widget.dart';
import '../../../users_info/widgets/user_rating_stars_widget.dart';
import '../../../users_info/widgets/views/user_info_follow_button_widget.dart';
import '../../providers/user_info_details_controller_provider.dart';
import '../../values/user_info_details_texts.dart';

/// Profile header: the seller's gradient tints the paper behind a large avatar, then name, bio,
/// a few quiet facts, three stats that count up, and the follow button.
class UserInfoDetailsHeaderView extends HookConsumerWidget {
  const UserInfoDetailsHeaderView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final scheme = context.theme.colorScheme;
    final isDark = context.theme.brightness == Brightness.dark;
    final paper = context.theme.scaffoldBackgroundColor;
    final texts = UserInfoDetailsTexts.of(context);
    final top = MediaQuery.paddingOf(context).top;

    final isLoading = ref.watch(userInfoDetailsControllerProvider.select((value) => value.isLoading));
    final user = ref.watch(userInfoDetailsControllerProvider.select((value) => value.user));
    final currentUser = ref.watch(userInfoDetailsControllerProvider.select((value) => value.currentUser));

    // Followers change locally when the current user follows / unfollows from this page
    final followersDelta = useState(0);

    final isCurrentUser = user.id != null && user.id == currentUser?.id;
    final colors = UserInitialsAvatarWidget.gradientOf(user.username, dark: isDark);
    final muted = scheme.onSurface.withValues(alpha: 0.55);

    final backdrop = Positioned(
      top: 0,
      left: 0,
      right: 0,
      height: top + 250,
      child: IgnorePointer(
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 700),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: isLoading
                  ? [scheme.secondary, paper]
                  : [
                      Color.lerp(paper, colors.first, isDark ? 0.22 : 0.30)!,
                      Color.lerp(paper, colors.last, isDark ? 0.10 : 0.12)!,
                      paper,
                    ],
            ),
          ),
        ),
      ),
    );

    if (isLoading) {
      return Stack(
        children: [
          backdrop,
          Padding(
            padding: EdgeInsets.only(top: top + 120, bottom: 60),
            child: const Center(child: AppOrbitLoader(size: 44)),
          ),
        ],
      );
    }

    final isOnline = isCurrentUser || ((user.isOnlineVisibilityActivated ?? true) && (user.isOnlineByLastSeenAt ?? false));
    final lastSeen = user.lastSeenSince(ref: ref);
    final postedAds = user.postedAds?.length ?? user.postedAdCount ?? 0;
    final rating = (user.aggregateRating ?? 0).toDouble();
    final followers = (user.followers?.length ?? 0) + followersDelta.value;

    Widget fact(IconData icon, String text, {Color? dot}) => Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(
            color: scheme.surface.withValues(alpha: 0.7),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: scheme.onSurface.withValues(alpha: 0.06)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (dot != null)
                Container(width: 7, height: 7, decoration: BoxDecoration(color: dot, shape: BoxShape.circle))
              else
                Icon(icon, size: 14, color: muted),
              const SizedBox(width: 6),
              Text(text, style: TextStyle(fontSize: 12.5, color: muted, fontWeight: FontWeight.w600, height: 1.2)),
            ],
          ),
        );

    return Stack(
      children: [
        backdrop,
        Padding(
          padding: EdgeInsets.fromLTRB(20, top + 64, 20, 12),
          child: Column(
            children: [
              AppSettleIn(
                offsetY: 10,
                child: UserInitialsAvatarWidget(
                  name: user.username,
                  pictureUri: user.profilePictureUri,
                  size: 96,
                  withRing: true,
                  isOnline: isOnline,
                ),
              ),
              const SizedBox(height: 14),
              AppSettleIn(
                index: 1,
                child: Text(
                  user.username ?? context.localization.username,
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: scheme.onSurface, height: 1.3),
                ),
              ),
              if ((user.bio ?? '').trim().isNotEmpty) ...[
                const SizedBox(height: 6),
                AppSettleIn(
                  index: 2,
                  child: Text(
                    user.bio!,
                    textAlign: TextAlign.center,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 14.5, color: scheme.onSurface.withValues(alpha: 0.72), height: 1.6),
                  ),
                ),
              ],
              const SizedBox(height: 12),
              AppSettleIn(
                index: 3,
                child: Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    fact(
                      Icons.circle,
                      isOnline ? context.localization.online : '${context.localization.lastSeenSince} ${lastSeen ?? ''}',
                      dot: isOnline ? const Color(0xFF3DBE7A) : scheme.onSurface.withValues(alpha: 0.25),
                    ),
                    if ((user.memberSince ?? '').isNotEmpty) fact(Icons.event_available_rounded, '${context.localization.memberSince} ${user.memberSince}'),
                    if ((user.address ?? '').isNotEmpty) fact(Icons.place_outlined, user.address!),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Stats
              AppSettleIn(
                index: 4,
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  decoration: BoxDecoration(
                    color: scheme.surface,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: scheme.onSurface.withValues(alpha: 0.07)),
                  ),
                  child: IntrinsicHeight(
                    child: Row(
                      children: [
                        Expanded(
                          child: _Stat(
                            value: AppCountUpText(
                              value: postedAds,
                              delay: const Duration(milliseconds: 260),
                              format: (v) => '${v.toInt()}',
                              style: _Stat.valueStyle(scheme),
                            ),
                            label: texts.ads,
                          ),
                        ),
                        VerticalDivider(width: 1, color: scheme.onSurface.withValues(alpha: 0.07)),
                        Expanded(
                          child: _Stat(
                            value: rating > 0
                                ? Column(
                                    children: [
                                      AppCountUpText(
                                        value: rating,
                                        delay: const Duration(milliseconds: 320),
                                        format: (v) => v.toStringAsFixed(1),
                                        style: _Stat.valueStyle(scheme),
                                      ),
                                      UserRatingStarsWidget(rating: rating, size: 12),
                                    ],
                                  )
                                : Text('—', style: _Stat.valueStyle(scheme)),
                            label: texts.rating,
                          ),
                        ),
                        VerticalDivider(width: 1, color: scheme.onSurface.withValues(alpha: 0.07)),
                        Expanded(
                          child: _Stat(
                            value: AppCountUpText(
                              value: followers,
                              delay: const Duration(milliseconds: 380),
                              format: (v) => '${v.toInt()}',
                              style: _Stat.valueStyle(scheme),
                            ),
                            label: texts.followers,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              if (!isCurrentUser) ...[
                const SizedBox(height: 14),
                AppSettleIn(
                  index: 5,
                  child: UserInfoFollowButtonWidget(
                    userInfo: user,
                    currentUserId: currentUser?.id ?? -1,
                    isExpanded: true,
                    height: 50,
                    onUserFollowToggled: (userId, newIsFollowed) {
                      followersDelta.value += newIsFollowed ? 1 : -1;
                    },
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _Stat extends StatelessWidget {
  final Widget value;
  final String label;

  const _Stat({
    required this.value,
    required this.label,
  });

  static TextStyle valueStyle(ColorScheme scheme) => TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: scheme.onSurface, height: 1.25);

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        value,
        const SizedBox(height: 2),
        Text(label, style: TextStyle(fontSize: 12, color: scheme.onSurface.withValues(alpha: 0.55), height: 1.3)),
      ],
    );
  }
}
