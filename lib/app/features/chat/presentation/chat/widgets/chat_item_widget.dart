import 'package:ads_mah_mobile/app/core/extensions/colors_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_urls.dart';
import 'package:ads_mah_mobile/app/features/auth/providers/auth_service_provider.dart';
import 'package:ads_mah_mobile/app/features/chat/domain/entities/chat.dart';
import 'package:ads_mah_mobile/app/features/chat/presentation/chat/routing/chat_routing.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get_time_ago/get_time_ago.dart';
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
        final timeAgo = lastMessageTime != null
            ? GetTimeAgo.parse(
                lastMessageTime,
              )
            : '';

        final profilePicUrl = otherParty.profilePictureUri != null ? '${AppUrls.serverUrl}/storage/${otherParty.profilePictureUri}' : null;

        final adImageUrl = chat.adImageUrl != null ? '${AppUrls.serverUrl}/storage/${chat.adImageUrl}' : null;

        return InkWell(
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
                // Profile picture
                _buildProfilePicture(
                  context,
                  profilePicUrl,
                  otherParty.fullName,
                ),

                Gap(
                  AppDimensions.marginOrPadding12,
                ),

                // Chat info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Name and time
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // Name
                          Expanded(
                            child: Text(
                              otherParty.fullName.isNotEmpty ? otherParty.fullName : otherParty.username,
                              style: context.theme.textTheme.titleMedium?.copyWith(
                                fontWeight: chat.unreadCount > 0 ? FontWeight.bold : FontWeight.normal,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),

                          // Time
                          if (timeAgo.isNotEmpty)
                            Text(
                              timeAgo,
                              style: context.theme.textTheme.bodySmall?.copyWith(
                                color: context.theme.colorScheme.onSurface.applyOpacity(
                                  value: AppConstants.opacity_05,
                                ),
                              ),
                            ),
                        ],
                      ),

                      Gap(
                        AppDimensions.marginOrPadding04,
                      ),

                      // Last message and unread badge
                      Row(
                        children: [
                          // Last message or typing indicator
                          Expanded(
                            child: chat.isOtherPartyTyping
                                ? Text(
                                    context.localization.typing,
                                    style: context.theme.textTheme.bodyMedium?.copyWith(
                                      color: context.theme.colorScheme.primary,
                                      fontStyle: FontStyle.italic,
                                    ),
                                  )
                                : Text(
                                    lastMessageText,
                                    style: context.theme.textTheme.bodyMedium?.copyWith(
                                      color: chat.unreadCount > 0
                                          ? context.theme.colorScheme.onSurface
                                          : context.theme.colorScheme.onSurface.applyOpacity(
                                              value: AppConstants.opacity_06,
                                            ),
                                      fontWeight: chat.unreadCount > 0 ? FontWeight.w500 : FontWeight.normal,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                          ),

                          // Unread count badge
                          if (chat.unreadCount > 0)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: AppDimensions.marginOrPadding08,
                                vertical: AppDimensions.marginOrPadding02,
                              ),
                              decoration: BoxDecoration(
                                color: context.theme.colorScheme.primary,
                                borderRadius: BorderRadius.circular(
                                  AppDimensions.radius12,
                                ),
                              ),
                              child: Text(
                                chat.unreadCount > 99 ? '99+' : chat.unreadCount.toString(),
                                style: context.theme.textTheme.bodySmall?.copyWith(
                                  color: context.theme.colorScheme.onPrimary,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),

                // Ad image thumbnail (if available)
                if (adImageUrl != null) ...[
                  Gap(
                    AppDimensions.marginOrPadding12,
                  ),
                  _buildAdThumbnail(
                    context,
                    adImageUrl,
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildProfilePicture(
    BuildContext context,
    String? imageUrl,
    String name,
  ) {
    const size = AppDimensions.height56;

    if (imageUrl != null) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(
          size / 2,
        ),
        child: CachedNetworkImage(
          imageUrl: imageUrl,
          width: size,
          height: size,
          fit: BoxFit.cover,
          placeholder: (
            BuildContext context,
            String url,
          ) =>
              _buildPlaceholder(
            context,
            name,
            size,
          ),
          errorWidget: (
            BuildContext context,
            String url,
            Object error,
          ) =>
              _buildPlaceholder(
            context,
            name,
            size,
          ),
        ),
      );
    }

    return _buildPlaceholder(
      context,
      name,
      size,
    );
  }

  Widget _buildPlaceholder(
    BuildContext context,
    String name,
    double size,
  ) {
    final initial = name.isNotEmpty ? name[0].toUpperCase() : '?';

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: context.theme.colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(
          size / 2,
        ),
      ),
      child: Center(
        child: Text(
          initial,
          style: context.theme.textTheme.titleLarge?.copyWith(
            color: context.theme.colorScheme.onPrimaryContainer,
          ),
        ),
      ),
    );
  }

  Widget _buildAdThumbnail(
    BuildContext context,
    String imageUrl,
  ) {
    const size = AppDimensions.height56;

    return ClipRRect(
      borderRadius: BorderRadius.circular(
        AppDimensions.radius08,
      ),
      child: CachedNetworkImage(
        imageUrl: imageUrl,
        width: size,
        height: size,
        fit: BoxFit.cover,
        placeholder: (
          BuildContext context,
          String url,
        ) =>
            Container(
          width: size,
          height: size,
          color: context.theme.colorScheme.surfaceVariant,
          child: Icon(
            Icons.image_outlined,
            color: context.theme.colorScheme.onSurfaceVariant,
            size: size * 0.4,
          ),
        ),
        errorWidget: (
          BuildContext context,
          String url,
          Object error,
        ) =>
            Container(
          width: size,
          height: size,
          color: context.theme.colorScheme.surfaceVariant,
          child: Icon(
            Icons.broken_image_outlined,
            color: context.theme.colorScheme.onSurfaceVariant,
            size: size * 0.4,
          ),
        ),
      ),
    );
  }
}
