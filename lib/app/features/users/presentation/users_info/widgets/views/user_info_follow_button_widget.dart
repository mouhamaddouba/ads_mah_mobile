import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/widget_ref_extensions.dart';
import 'package:ads_mah_mobile/app/core/motion/app_motion.dart';
import 'package:ads_mah_mobile/app/core/motion/app_orbit_loader.dart';
import 'package:ads_mah_mobile/app/core/motion/app_pop_burst.dart';
import 'package:ads_mah_mobile/app/core/motion/app_pressable.dart';
import 'package:ads_mah_mobile/app/features/users/providers/users_info_follow_changes_tracking_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../domain/entities/user_info.dart';
import '../../providers/users_info_controller_provider.dart';

/// Follow button with a state change you can feel.
///
/// Not followed: a filled ink pill with a plus. On tap the label gives way to a small orbit while
/// the request runs, then the pill drains into a soft outline, the plus turns into a check and a
/// burst of seeds pops around it. Unfollowing just eases back.
class UserInfoFollowButtonWidget extends HookConsumerWidget {
  final UserInfo userInfo;
  final int currentUserId;
  final bool isExpanded;
  final double height;
  final void Function(
    int userId,
    bool newIsFollowed,
  )? onUserFollowToggled;

  const UserInfoFollowButtonWidget({
    super.key,
    required this.userInfo,
    required this.currentUserId,
    this.isExpanded = false,
    this.height = 40,
    this.onUserFollowToggled,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final scheme = context.theme.colorScheme;

    final isFollowedByCurrentUserFromApi = userInfo.followers?.where(
          (
            UserInfo userInfo,
          ) {
            return userInfo.id == currentUserId;
          },
        ).isNotEmpty ??
        false;

    final userFollowChangeValueFromAnotherUi = ref.watch(
      usersInfoFollowChangesTrackingProvider.select(
        (value) => value,
      ),
    );

    final isTogglingState = useState<bool>(
      false,
    );

    final isFollowedState = useState<bool>(
      userFollowChangeValueFromAnotherUi[userInfo.id] ?? isFollowedByCurrentUserFromApi,
    );

    // The user (or the current user) may arrive after the first build: follow the API value
    useEffect(
      () {
        isFollowedState.value = userFollowChangeValueFromAnotherUi[userInfo.id] ?? isFollowedByCurrentUserFromApi;
        return;
      },
      [
        isFollowedByCurrentUserFromApi,
        userInfo.id,
      ],
    );

    useEffect(
      () {
        isFollowedState.value = userFollowChangeValueFromAnotherUi[userInfo.id] ?? isFollowedState.value;
        return;
      },
      [
        userFollowChangeValueFromAnotherUi,
      ],
    );

    final followed = isFollowedState.value;
    final toggling = isTogglingState.value;

    Future<void> onTap() async {
      if (toggling || userInfo.id == null) return;
      final controller = ref.read(
        usersInfoControllerProvider.notifier,
      );
      await controller.toggleFollow(
        followedUserId: userInfo.id!,
        currentIsFollowed: isFollowedState.value,
        onStart: () async {
          isTogglingState.value = true;
        },
        onSuccess: (
          String message,
        ) async {
          isTogglingState.value = false;
          isFollowedState.value = !isFollowedState.value;

          if (isFollowedState.value && context.mounted) {
            context.showToast(
              context.localization.youAreFollowingThisUser,
            );
          }

          onUserFollowToggled?.call(
            userInfo.id!,
            isFollowedState.value,
          );
        },
        onFailure: (
          String message,
          DialogTypeEnum dialogTypeEnum,
        ) async {
          isTogglingState.value = false;

          if (!context.mounted) return;
          await context.showAlertDialog<void>(
            message: message,
            dialogTypeEnum: dialogTypeEnum,
            onOk: () {
              ref.router.pop();
            },
          );
        },
      );
    }

    final foreground = followed ? scheme.primary : scheme.onPrimary;

    final label = Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        AppPopBurst(
          active: followed,
          color: scheme.primary,
          size: 46,
          child: AnimatedSwitcher(
            duration: AppMotion.medium,
            switchInCurve: AppMotion.softBack,
            transitionBuilder: (child, animation) => RotationTransition(
              turns: Tween(begin: -0.25, end: 0.0).animate(animation),
              child: ScaleTransition(scale: animation, child: child),
            ),
            child: Icon(
              followed ? Icons.check_rounded : Icons.add_rounded,
              key: ValueKey(followed),
              size: 18,
              color: foreground,
            ),
          ),
        ),
        const SizedBox(width: 6),
        AnimatedSwitcher(
          duration: AppMotion.quick,
          transitionBuilder: (child, animation) => FadeTransition(
            opacity: animation,
            child: ScaleTransition(scale: Tween(begin: 0.85, end: 1.0).animate(animation), child: child),
          ),
          child: Text(
            followed ? context.localization.followed : context.localization.follow,
            key: ValueKey(followed),
            maxLines: 1,
            style: TextStyle(color: foreground, fontWeight: FontWeight.w800, fontSize: 14, height: 1.2, leadingDistribution: TextLeadingDistribution.even),
          ),
        ),
      ],
    );

    return AppPressable(
      onTap: onTap,
      child: AnimatedContainer(
        duration: AppMotion.medium,
        curve: AppMotion.emphasized,
        height: height,
        width: isExpanded ? double.infinity : null,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: followed ? scheme.primary.withValues(alpha: 0.10) : scheme.primary,
          borderRadius: BorderRadius.circular(height / 2),
          border: Border.all(color: followed ? scheme.primary.withValues(alpha: 0.35) : scheme.primary, width: 1.2),
          boxShadow: followed
              ? const []
              : [
                  BoxShadow(
                    color: scheme.primary.withValues(alpha: 0.28),
                    blurRadius: 16,
                    offset: const Offset(0, 6),
                  ),
                ],
        ),
        child: AnimatedSize(
          duration: AppMotion.medium,
          curve: AppMotion.emphasized,
          child: Center(
            widthFactor: isExpanded ? null : 1,
            child: toggling
                ? AppOrbitLoader(
                    size: 24,
                    color: foreground,
                  )
                : label,
          ),
        ),
      ),
    );
  }
}
