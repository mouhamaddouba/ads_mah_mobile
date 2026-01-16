import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_urls.dart';
import 'package:ads_mah_mobile/app/features/auth/providers/auth_service_provider.dart';
import 'package:ads_mah_mobile/app/features/chat/domain/entities/chat.dart';
import 'package:ads_mah_mobile/app/features/chat/presentation/chat/routing/chat_routing.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_ripple_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

/// Widget displaying a single chat item in the list.
class ChatItemWidget extends ConsumerWidget {
  final Chat chat;

  const ChatItemWidget({
    super.key,
    required this.chat,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final authService = ref.read(
      authServiceProvider,
    );

    return FutureBuilder(
      future: authService.user,
      builder: (
        BuildContext context,
        AsyncSnapshot<dynamic> snapshot,
      ) {
        final currentUserId = snapshot.data?.id ?? 0;
        final otherParty = chat.getOtherParty(
          currentUserId,
        );

        final lastMessageText = chat.lastMessage?.content ?? '';
        final lastMessageTime = chat.lastMessage?.createdAt;

        // Format date as YYYY-MM-DD
        final dateText = lastMessageTime != null
            ? '${lastMessageTime.year}-${lastMessageTime.month.toString().padLeft(2, '0')}-${lastMessageTime.day.toString().padLeft(2, '0')}'
            : '';

        // Username for bottom line
        final usernameText = otherParty.username.isNotEmpty ? otherParty.username : '';

        final adImageUrl = chat.adImageUrl != null ? '${AppUrls.serverUrl}/storage/${chat.adImageUrl}' : null;

        return AppRippleWidget(
          onTap: () {
            context.chatToChatDetails(
              chatId: chat.id,
            );
          },
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: AppDimensions.marginOrPadding16,
              vertical: AppDimensions.marginOrPadding12,
            ),
            child: Row(
              children: [
                // Ad image thumbnail on the left/start
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    if (adImageUrl != null)
                      _buildAdThumbnail(
                        context,
                        adImageUrl,
                      )
                    else
                      _buildPlaceholderAdImage(
                        context,
                      ),
                    if (chat.unreadCount > 0)
                      PositionedDirectional(
                        top: -AppDimensions.marginOrPadding04,
                        end: -AppDimensions.marginOrPadding04,
                        child: _buildUnreadBadge(
                          context,
                        ),
                      ),
                  ],
                ),
                Gap(
                  AppDimensions.marginOrPadding12,
                ),

                // Chat info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Ad title
                      AppTextWidget(
                        chat.adTitle.isNotEmpty ? chat.adTitle : (otherParty.fullName.isNotEmpty ? otherParty.fullName : otherParty.username),
                        fontWeight: FontWeight.bold,
                        fontSize: AppDimensions.fontSize16,
                        maxLines: 1,
                      ),

                      Gap(
                        AppDimensions.marginOrPadding04,
                      ),

                      // Last message or typing indicator
                      chat.isOtherPartyTyping
                          ? AppTextWidget(
                              context.localization.typing,
                              textColor: context.theme.colorScheme.primary,
                              maxLines: 1,
                            )
                          : AppTextWidget(
                              lastMessageText,
                              textColor: context.theme.colorScheme.onSurfaceVariant,
                              fontWeight: chat.unreadCount > 0 ? FontWeight.w500 : FontWeight.normal,
                              maxLines: 1,
                            ),

                      Gap(
                        AppDimensions.marginOrPadding04,
                      ),

                      // Username and Date
                      Row(
                        children: [
                          if (usernameText.isNotEmpty) ...[
                            AppTextWidget(
                              usernameText,
                              textColor: context.theme.colorScheme.outline,
                              fontSize: AppDimensions.fontSize12,
                            ),
                            if (dateText.isNotEmpty) ...[
                              AppTextWidget(
                                ' · ',
                                textColor: context.theme.colorScheme.outline,
                                fontSize: AppDimensions.fontSize12,
                              ),
                              AppTextWidget(
                                dateText,
                                textColor: context.theme.colorScheme.outline,
                                fontSize: AppDimensions.fontSize12,
                              ),
                            ],
                          ] else if (dateText.isNotEmpty)
                            AppTextWidget(
                              dateText,
                              textColor: context.theme.colorScheme.outline,
                              fontSize: AppDimensions.fontSize12,
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildPlaceholderAdImage(
    BuildContext context,
  ) {
    const size = AppDimensions.height56;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: context.theme.colorScheme.surface,
        borderRadius: const BorderRadiusDirectional.only(
          topStart: Radius.circular(
            AppDimensions.radius16,
          ),
          topEnd: Radius.circular(
            AppDimensions.radius16,
          ),
          bottomEnd: Radius.circular(
            AppDimensions.radius16,
          ),
          bottomStart: Radius.zero,
        ),
      ),
      child: Icon(
        Icons.image_outlined,
        color: context.theme.colorScheme.onSurface,
        size: size * 0.4,
      ),
    );
  }

  Widget _buildAdThumbnail(
    BuildContext context,
    String imageUrl,
  ) {
    const size = AppDimensions.height56;

    return ClipRRect(
      borderRadius: const BorderRadiusDirectional.only(
        topStart: Radius.circular(
          AppDimensions.radius16,
        ),
        topEnd: Radius.circular(
          AppDimensions.radius16,
        ),
        bottomEnd: Radius.circular(
          AppDimensions.radius16,
        ),
        bottomStart: Radius.zero,
      ).resolve(
        Directionality.of(
          context,
        ),
      ),
      child: AppImageWidget(
        path: imageUrl,
        width: size,
        height: size,
        fit: BoxFit.cover,
        radius: AppDimensions.zero,
        isRounded: false,
        disablePreview: true,
        isPadding: false,
      ),
    );
  }

  Widget _buildUnreadBadge(
    BuildContext context,
  ) {
    return Container(
      padding: const EdgeInsets.all(
        AppDimensions.marginOrPadding04,
      ),
      constraints: const BoxConstraints(
        minWidth: AppDimensions.width20,
        minHeight: AppDimensions.height20,
      ),
      decoration: BoxDecoration(
        color: context.theme.colorScheme.error,
        shape: BoxShape.circle,
        border: Border.all(
          color: context.theme.colorScheme.surface,
          width: 2,
        ),
      ),
      alignment: Alignment.center,
      child: AppTextWidget(
        chat.unreadCount > 99 ? '99+' : chat.unreadCount.toString(),
        textColor: context.theme.colorScheme.onError,
        fontSize: AppDimensions.fontSize10,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}
