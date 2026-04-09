import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_assets_provider.dart';
import 'package:ads_mah_mobile/app/features/complaints/core/values/enums/complaint_target_type_enum.dart';
import 'package:ads_mah_mobile/app/features/complaints/presentation/complaints_view.dart';
import 'package:ads_mah_mobile/app/features/users/presentation/extensions/user_info_extensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_back_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_ripple_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:ads_mah_mobile/app/routing/app_router_routes.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../chat/providers/chat_controller_provider.dart';
import '../../providers/chat_details_controller_provider.dart';

/// App bar for the chat details screen showing other party info.
class ChatDetailsAppBarView extends ConsumerWidget implements PreferredSizeWidget {
  final int chatId;

  const ChatDetailsAppBarView({
    super.key,
    required this.chatId,
  });

  @override
  Size get preferredSize => const Size.fromHeight(
        kToolbarHeight,
      );

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final chat = ref.watch(
      chatDetailsControllerProvider.select(
        (
          value,
        ) =>
            value.chat,
      ),
    );

    final currentUserId = ref.watch(
      chatDetailsControllerProvider.select(
        (
          value,
        ) =>
            value.currentUserId,
      ),
    );

    final isOtherPartyTyping = ref.watch(
      chatDetailsControllerProvider.select(
        (
          value,
        ) =>
            value.isOtherPartyTyping,
      ),
    );

    final isBlocked = ref.watch(
      chatDetailsControllerProvider.select(
        (
          value,
        ) =>
            value.isBlocked,
      ),
    );

    final isOtherPartyOnline = ref.watch(
      chatDetailsControllerProvider.select(
        (
          value,
        ) =>
            value.isEffectiveOnline,
      ),
    );

    final otherPartyLastSeenAt = ref.watch(
      chatDetailsControllerProvider.select(
        (
          value,
        ) =>
            value.otherPartyLastSeenAt,
      ),
    );

    // Forces rebuild to update "time ago" texts
    ref.watch(
      chatDetailsControllerProvider.select(
        (
          value,
        ) =>
            value.lastStatusUpdateAt,
      ),
    );

    final otherParty = chat?.getOtherParty(
      currentUserId,
    );

    final appAssets = ref.read(
      appAssetsProvider,
    );

    final profilePicUrl = otherParty?.profilePictureUri?.toServerUrl;

    return Row(
      children: [
        // Back
        AppBackWidget(),

        // Space
        const Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Title
        Expanded(
          child: AppRippleWidget(
            onTap: () {
              if (otherParty != null) {
                context.pushNamed(
                  AppRouterEnum.userDetails.name,
                  pathParameters: {
                    'userId': otherParty.id.toString(),
                  },
                );
              }
            },
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (otherParty != null)
                  Stack(
                    children: [
                      AppImageWidget(
                        path: profilePicUrl ?? appAssets.user,
                        backgroundColor: profilePicUrl != null ? null : AppColors.gray10,
                        isPadding: profilePicUrl == null,
                        paddingValue: profilePicUrl != null ? AppDimensions.zero : AppDimensions.marginOrPadding12,
                        width: AppDimensions.width40,
                        height: AppDimensions.height40,
                        radius: AppDimensions.radius60,
                        isRounded: true,
                        fit: BoxFit.cover,
                        disablePreview: false,
                      ),
                      if (isOtherPartyOnline && !isBlocked)
                        PositionedDirectional(
                          bottom: 0,
                          end: 0,
                          child: Container(
                            width: 12,
                            height: 12,
                            decoration: BoxDecoration(
                              color: Colors.green,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: context.theme.colorScheme.surface,
                                width: 2,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),

                // Space
                const Gap(
                  AppDimensions.marginOrPadding10,
                ),

                // Name and status
                Flexible(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Name
                      AppTextWidget(
                        otherParty?.fullName.isNotEmpty == true ? otherParty!.fullName : otherParty?.username ?? '',
                        fontWeight: FontWeight.bold,
                        fontSize: AppDimensions.fontSize14,
                        textAlign: TextAlign.start,
                        maxLines: 1,
                      ),

                      // Status
                      if (isOtherPartyTyping && !isBlocked)
                        AppTextWidget(
                          context.localization.typing,
                          textColor: context.theme.colorScheme.primary,
                          fontSize: AppDimensions.fontSize10,
                          textAlign: TextAlign.start,
                        )

                      // Online
                      else if (isOtherPartyOnline && !isBlocked)
                        AppTextWidget(
                          context.localization.online,
                          textColor: Colors.green,
                          fontSize: AppDimensions.fontSize10,
                          textAlign: TextAlign.start,
                        )

                      // Last seen
                      else if (otherPartyLastSeenAt != null && !isBlocked)
                        AppTextWidget(
                          '${context.localization.lastSeenSince} ${otherParty?.toUserInfo().lastSeenSince(ref: ref)}',
                          textColor: AppColors.gray10,
                          fontSize: AppDimensions.fontSize10,
                          textAlign: TextAlign.start,
                          maxLines: 1,
                        ),
                    ],
                  ),
                ),

                // Profile picture
              ],
            ),
          ),
        ),

        // Menu
        PopupMenuButton<String>(
          icon: Icon(
            Icons.more_vert,
            color: context.theme.colorScheme.onSurface,
          ),
          onSelected: (
            value,
          ) async {
            final controller = ref.read(
              chatDetailsControllerProvider.notifier,
            );

            if (value == 'delete') {
              final chatController = ref.read(
                chatControllerProvider.notifier,
              );
              final chatId = ref
                  .read(
                    chatDetailsControllerProvider,
                  )
                  .chat
                  ?.id;

              if (chatId == null) return;

              await context.showAlertDialog<void>(
                title: context.localization.deleteChat,
                message: context.localization.areYouSureToDelete,
                dialogTypeEnum: DialogTypeEnum.warning,
                textOk: context.localization.ok,
                textCancel: context.localization.cancel,
                onOk: () async {
                  await chatController.deleteSingleChat(
                    chatId: chatId,
                    onFailure: (message, dialogType) async {
                      await context.showAlertDialog<void>(
                        message: message,
                        dialogTypeEnum: dialogType,
                        onOk: () => context.pop(),
                      );
                    },
                    onSuccess: () {
                      context.showToast(context.localization.chatDeletedSuccessfully);
                      context.pop(); // Go back to chat list
                    },
                  );
                },
                onCancel: () => context.pop(),
              );
            } else if (value == 'block') {
              await controller.blockUser(
                onFailure: (message, dialogType) async {
                  await context.showAlertDialog(
                    message: message,
                    dialogTypeEnum: dialogType,
                    onOk: () => context.pop(),
                  );
                },
                onSuccess: () {
                  context.showToast(context.localization.userBlockedSuccessfully);
                },
              );
            } else if (value == 'unblock') {
              await controller.unblockUser(
                onFailure: (message, dialogType) async {
                  await context.showAlertDialog(
                    message: message,
                    dialogTypeEnum: dialogType,
                    onOk: () => context.pop(),
                  );
                },
                onSuccess: () {
                  context.showToast(context.localization.userUnblockedSuccessfully);
                },
              );
            } else if (value == 'report') {
              final state = ref.read(chatDetailsControllerProvider);
              final otherParty = state.chat?.getOtherParty(state.currentUserId);

              if (otherParty != null) {
                await context.showAlertDialog(
                  dialogTypeEnum: DialogTypeEnum.neutral,
                  onClose: () {},
                  content: ComplaintsView(
                    target: ComplaintTargetTypeEnum.user,
                    complaintAboutUserIdValue: otherParty.id,
                  ),
                );
              }
            }
          },
          itemBuilder: (
            context,
          ) {
            final isBlockedByMe = ref
                .read(
                  chatDetailsControllerProvider,
                )
                .isBlockedByMe;

            return [
              PopupMenuItem(
                value: isBlockedByMe ? 'unblock' : 'block',
                child: AppTextWidget(
                  isBlockedByMe ? context.localization.unblockUser : context.localization.blockUser,
                ),
              ),
              PopupMenuItem(
                value: 'report',
                child: AppTextWidget(
                  context.localization.reportUser,
                ),
              ),
              PopupMenuItem(
                value: 'delete',
                child: AppTextWidget(
                  context.localization.deleteChat,
                  textColor: AppColors.red01,
                ),
              ),
            ];
          },
        ),
      ],
    );
  }
}
