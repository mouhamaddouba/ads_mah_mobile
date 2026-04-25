import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import "package:ads_mah_mobile/app/core/extensions/widget_ref_extensions.dart";
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/users/providers/users_info_follow_changes_tracking_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../domain/entities/user_info.dart';
import '../../providers/users_info_controller_provider.dart';

class UserInfoFollowButtonWidget extends HookConsumerWidget {
  final UserInfo userInfo;
  final int currentUserId;
  final void Function(
    int userId,
    bool newIsFollowed,
  )? onUserFollowToggled;

  const UserInfoFollowButtonWidget({
    super.key,
    required this.userInfo,
    required this.currentUserId,
    this.onUserFollowToggled,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isFollowedByCurrentUserFromApi = userInfo.followers?.where(
          (
            UserInfo userInfo,
          ) {
            return userInfo.id == currentUserId;
          },
        ).isNotEmpty ??
        false;

    // TODO: See ad widget favorite button, similar case, needs to flip watch only value[userInfo.id!]
    final userFollowChangeValueFromAnotherUi = ref.watch(
      usersInfoFollowChangesTrackingProvider.select(
        (value) => value,
      ),
    );

    final isTogglingState = useState<bool>(
      false,
    );

    final isFollowedState = useState<bool>(
      userFollowChangeValueFromAnotherUi[userInfo.id!] ?? isFollowedByCurrentUserFromApi,
    );

    useEffect(
      () {
        isFollowedState.value =
            userFollowChangeValueFromAnotherUi[userInfo.id!] ?? isFollowedState.value;
        return;
      },
      [
        userFollowChangeValueFromAnotherUi,
      ],
    );

    return AppContainerWidget(
      width: AppDimensions.width80,
      height: AppDimensions.height40,
      padding: EdgeInsetsDirectional.zero,
      border: Border.all(
        color: context.theme.colorScheme.onSurface,
      ),
      child: Center(
        child: isTogglingState.value
            ? const AppProgressWidget(
                size: AppDimensions.circleSize20,
              )
            : AppButtonWidget(
                text:
                    !isFollowedState.value ? context.localization.follow : context.localization.followed,
                textColor: context.theme.colorScheme.onSurface,
                color: context.theme.colorScheme.surface,
                fontWeight: FontWeight.w400,
                isGradient: false,
                icon: !isFollowedState.value
                    ? null
                    : AppIconWidget(
                        iconData: Icons.check,
                        color: context.theme.colorScheme.onSurface,
                      ),
                onPressed: () async {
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

                      if (isFollowedState.value) {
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

                      await context.showAlertDialog(
              message: message,
              dialogTypeEnum: dialogTypeEnum,
              onOk: () {
                ref.router.pop();
              },
            );
                    },
                  );
                },
              ),
      ),
    );
  }
}