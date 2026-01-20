import 'package:ads_mah_mobile/app/core/extensions/colors_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_urls.dart';
import 'package:ads_mah_mobile/app/features/chat/domain/entities/chat.dart';
import 'package:ads_mah_mobile/app/features/chat/domain/entities/chat_message.dart';
import 'package:ads_mah_mobile/app/features/chat/presentation/chat/providers/chat_controller_provider.dart';
import 'package:ads_mah_mobile/app/features/chat/presentation/chat/routing/chat_routing.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_ripple_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:go_router/go_router.dart';

/// Widget displaying a single chat item in the list.
class ChatWidget extends ConsumerWidget {
  final Chat chat;

  const ChatWidget({
    super.key,
    required this.chat,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final state = ref.watch(
      chatControllerProvider,
    );
    final currentUserId = state.currentUserId;
    final otherParty = chat.getOtherParty(
      currentUserId,
    );

    // Improve last message text to handle empty content and message types
    String lastMessageText = '';
    if (chat.isOtherPartyTyping) {
      lastMessageText = context.localization.typing;
    } else if (chat.lastMessage != null) {
      if (chat.lastMessage!.type == ChatMessageType.image) {
        lastMessageText = '🖼️ ${context.localization.image}';
      } else {
        lastMessageText = chat.lastMessage!.content;
      }
    } else {
      lastMessageText = '';
    }

    final lastMessageTime = chat.lastMessage?.createdAt;

    // Format date as YYYY-MM-DD
    final dateText = lastMessageTime != null
        ? '${lastMessageTime.year}-${lastMessageTime.month.toString().padLeft(2, '0')}-${lastMessageTime.day.toString().padLeft(2, '0')}'
        : '';

    // Username for bottom line
    final usernameText = otherParty.username.isNotEmpty ? otherParty.username : '';

    final adImageUrl = chat.adImageUrl != null ? '${AppUrls.serverUrl}/storage/${chat.adImageUrl}' : null;

    final isSelectionMode = ref.watch(
      chatControllerProvider.select((value) => value.isSelectionMode),
    );
    final isSelected = ref.watch(
      chatControllerProvider.select((value) => value.selectedChatIds.contains(chat.id)),
    );

    Widget content = Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.marginOrPadding16,
        vertical: AppDimensions.marginOrPadding12,
      ),
      child: Row(
        children: [
          // Ad image thumbnail on the left/start
          Stack(
            clipBehavior: Clip.none,
            children: [
              // Image
              if (adImageUrl != null)
                _buildAdThumbnail(
                  context,
                  adImageUrl,
                )

              // Placeholder
              else
                _buildPlaceholderAdImage(
                  context,
                ),

              // Overlay
              _buildGradientOverlay(),

              // Unread count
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

          // Sapce
          const Gap(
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

                const Gap(
                  AppDimensions.marginOrPadding04,
                ),

                // Last message or typing indicator
                AppTextWidget(
                  lastMessageText,
                  fontSize: AppDimensions.fontSize14,
                  textColor: chat.isOtherPartyTyping
                      ? const Color(0xFFEF4444) // Vibrant red for typing
                      : (chat.unreadCount > 0 ? context.theme.colorScheme.onSurface : context.theme.colorScheme.onSurfaceVariant),
                  fontWeight: (chat.isOtherPartyTyping || chat.unreadCount > 0) ? FontWeight.w700 : FontWeight.normal,
                  maxLines: 1,
                ),

                const Gap(
                  AppDimensions.marginOrPadding04,
                ),

                // Username and Date (Username first, then Dot, then Date)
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

          // Selection Checkbox
          if (isSelectionMode) ...[
            const Gap(AppDimensions.marginOrPadding08),
            Transform.scale(
              scale: 1.2,
              child: Checkbox(
                value: isSelected,
                activeColor: Colors.red, // Matching theme from screenshots
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4),
                ),
                onChanged: (value) {
                  ref.read(chatControllerProvider.notifier).toggleChatSelection(chat.id);
                },
              ),
            ),
          ],
        ],
      ),
    );

    if (isSelectionMode) {
      return AppRippleWidget(
        onTap: () {
          ref.read(chatControllerProvider.notifier).toggleChatSelection(chat.id);
        },
        onLongPress: () {
          ref.read(chatControllerProvider.notifier).toggleChatSelection(chat.id);
        },
        child: Container(
          color: isSelected ? Colors.red.withOpacity(0.05) : null,
          child: content,
        ),
      );
    }

    // Swipe to delete when NOT in selection mode
    return Dismissible(
      key: ValueKey(chat.id),
      direction: DismissDirection.endToStart,
      background: Container(
        color: Colors.red,
        alignment: AlignmentDirectional.centerEnd,
        padding: const EdgeInsetsDirectional.only(
          end: AppDimensions.marginOrPadding16,
        ),
        child: const Icon(
          Icons.delete_outline,
          color: Colors.white,
          size: AppDimensions.iconSize24,
        ),
      ),
      confirmDismiss: (direction) async {
        return await context.showAlertDialog(
              message: context.localization.areYouSureToDelete, // Verify key
              dialogTypeEnum: DialogTypeEnum.warning,
              onCancel: () => context.pop(false),
              onOk: () {
                context.pop(true);
              },
            ) ??
            false;
      },
      onDismissed: (direction) {
        ref.read(chatControllerProvider.notifier).deleteSingleChat(
              chatId: chat.id,
              onFailure: (message, type) async {
                // If failure, we might need to refresh list or show toast.
                // Dismissible removes the item from UI immediately, so failure handling is tricky without refresh.
                await context.showAlertDialog(
                  message: message,
                  dialogTypeEnum: type,
                  onOk: () => context.pop(),
                );
              },
              onSuccess: () {},
            );
      },
      child: AppRippleWidget(
        onTap: () async {
          await ref
              .read(
                chatControllerProvider.notifier,
              )
              .markChatAsReadLocally(
                chatId: chat.id,
              );
          await context.chatToChatDetails(
            chatId: chat.id,
          );

          // Refresh chat list after returning from chat details
          await ref.read(chatControllerProvider.notifier).fetchChats(
                onFailure: (_, __) async {},
              );
        },
        onLongPress: () {
          ref.read(chatControllerProvider.notifier).toggleSelectionMode();
          ref.read(chatControllerProvider.notifier).toggleChatSelection(chat.id);
        },
        child: content,
      ),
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

  Widget _buildGradientOverlay() {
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
      ),
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
            colors: [
              Colors.black.applyOpacity(
                value: AppConstants.opacity_06,
              ),
              Colors.transparent,
              Colors.transparent,
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildUnreadBadge(
    BuildContext context, {
    bool isLarge = false,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isLarge ? AppDimensions.marginOrPadding06 : AppDimensions.marginOrPadding04,
        vertical: AppDimensions.marginOrPadding02,
      ),
      constraints: const BoxConstraints(
        minWidth: AppDimensions.width20,
        minHeight: AppDimensions.height20,
      ),
      decoration: BoxDecoration(
        color: const Color(
          0xFFEF4444,
        ), // Vibrant red
        shape: isLarge && chat.unreadCount > 9 ? BoxShape.rectangle : BoxShape.circle,
        borderRadius: isLarge && chat.unreadCount > 9 ? BorderRadius.circular(AppDimensions.radius10) : null,
      ),
      alignment: Alignment.center,
      child: AppTextWidget(
        chat.unreadCount > 99 ? '99+' : chat.unreadCount.toString(),
        textColor: Colors.white,
        fontSize: 11,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}
