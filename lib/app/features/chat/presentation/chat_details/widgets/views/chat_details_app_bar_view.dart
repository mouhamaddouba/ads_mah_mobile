import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_assets_provider.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_urls.dart';
import 'package:ads_mah_mobile/app/features/users/presentation/extensions/user_info_extensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_back_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_ripple_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:ads_mah_mobile/app/routing/app_router_routes.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/chat_details_controller_provider.dart';

/// App bar for the chat details screen showing other party info.
class ChatDetailsAppBarView extends ConsumerWidget implements PreferredSizeWidget {
  final int chatId;

  const ChatDetailsAppBarView({
    super.key,
    required this.chatId,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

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

    final isOtherPartyOnline = ref.watch(
      chatDetailsControllerProvider.select(
        (
          value,
        ) =>
            value.isOtherPartyOnline,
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

    final otherParty = chat?.getOtherParty(
      currentUserId,
    );

    final appAssets = ref.read(
      appAssetsProvider,
    );

    final profilePicUrl = otherParty?.profilePictureUri != null ? '${AppUrls.serverUrl}/storage/${otherParty!.profilePictureUri}' : null;

    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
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
                // Profile picture
                if (otherParty != null)
                  AppImageWidget(
                    path: profilePicUrl ?? appAssets.user,
                    backgroundColor: profilePicUrl != null ? null : AppColors.gray10,
                    isPadding: profilePicUrl == null,
                    paddingValue: profilePicUrl != null ? AppDimensions.zero : AppDimensions.marginOrPadding12,
                    width: AppDimensions.width40,
                    height: AppDimensions.height40,
                    radius: AppDimensions.radius60,
                    isRounded: true,
                    isCircle: true,
                    isCenter: true,
                    fit: BoxFit.cover,
                    disablePreview: false,
                  ),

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
                      if (isOtherPartyTyping)
                        AppTextWidget(
                          context.localization.typing,
                          textColor: context.theme.colorScheme.primary,
                          fontSize: AppDimensions.fontSize10,
                          textAlign: TextAlign.start,
                        )

                      // Online
                      else if (isOtherPartyOnline)
                        AppTextWidget(
                          context.localization.online,
                          textColor: Colors.green,
                          fontSize: AppDimensions.fontSize10,
                          textAlign: TextAlign.start,
                        )

                      // Last seen
                      else if (otherPartyLastSeenAt != null)
                        AppTextWidget(
                          '${context.localization.lastSeenAt} ${otherParty?.toUserInfo().lastSeenSince(ref: ref)}',
                          textColor: context.theme.colorScheme.outline,
                          fontSize: AppDimensions.fontSize10,
                          textAlign: TextAlign.start,
                          maxLines: 1,
                        ),
                    ],
                  ),
                ),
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
          ) {
            // Handle menu actions
          },
          itemBuilder: (
            context,
          ) =>
              [
            PopupMenuItem(
              value: 'delete',
              child: AppTextWidget(
                context.localization.delete,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
