import 'package:ads_mah_mobile/app/core/extensions/colors_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_urls.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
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
        ) => value.chat,
      ),
    );

    final currentUserId = ref.watch(
      chatDetailsControllerProvider.select(
        (
          value,
        ) => value.currentUserId,
      ),
    );

    final isOtherPartyTyping = ref.watch(
      chatDetailsControllerProvider.select(
        (
          value,
        ) => value.isOtherPartyTyping,
      ),
    );

    final isOtherPartyOnline = ref.watch(
      chatDetailsControllerProvider.select(
        (
          value,
        ) => value.isOtherPartyOnline,
      ),
    );

    final otherPartyLastSeenAt = ref.watch(
      chatDetailsControllerProvider.select(
        (
          value,
        ) => value.otherPartyLastSeenAt,
      ),
    );

    final otherParty = chat?.getOtherParty(
      currentUserId,
    );

    final profilePicUrl = otherParty?.profilePictureUri != null
        ? '${AppUrls.serverUrl}/storage/${otherParty!.profilePictureUri}'
        : null;

    return AppBar(
      backgroundColor: context.backgroundForSplashAndAuthPages,
      elevation: AppDimensions.zero,
      leadingWidth: AppDimensions.marginOrPadding30,
      title: Row(
        children: [
          // Profile picture
          if (otherParty != null)
            CircleAvatar(
              radius: AppDimensions.radius20,
              backgroundColor: context.theme.colorScheme.primaryContainer,
              backgroundImage: profilePicUrl != null
                  ? CachedNetworkImageProvider(
                      profilePicUrl,
                    )
                  : null,
              child: profilePicUrl == null
                  ? Text(
                      otherParty.fullName.isNotEmpty ? otherParty.fullName[0].toUpperCase() : '?',
                      style: context.theme.textTheme.titleMedium?.copyWith(
                        color: context.theme.colorScheme.onPrimaryContainer,
                      ),
                    )
                  : null,
            ),

          Gap(
            AppDimensions.marginOrPadding12,
          ),

          // Name and status
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  otherParty?.fullName.isNotEmpty == true
                      ? otherParty!.fullName
                      : otherParty?.username ?? '',
                  style: context.theme.textTheme.titleMedium,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                if (isOtherPartyTyping)
                  Text(
                    context.localization.typing,
                    style: context.theme.textTheme.bodySmall?.copyWith(
                      color: context.theme.colorScheme.primary,
                      fontStyle: FontStyle.italic,
                    ),
                  )
                else if (isOtherPartyOnline)
                  Text(
                    context.localization.online,
                    style: context.theme.textTheme.bodySmall?.copyWith(
                      color: Colors.green,
                    ),
                  )
                else if (otherPartyLastSeenAt != null)
                  Text(
                    '${context.localization.lastSeenAt} ${_formatLastSeen(
                      otherPartyLastSeenAt,
                    )}',
                    style: context.theme.textTheme.bodySmall?.copyWith(
                      color: context.theme.colorScheme.onSurface.applyOpacity(
                        value: AppConstants.opacity_05,
                      ),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
              ],
            ),
          ),
        ],
      ),
      actions: [
        PopupMenuButton<String>(
          onSelected:
              (
                value,
              ) {
                // Handle menu actions
              },
          itemBuilder:
              (
                context,
              ) => [
                PopupMenuItem(
                  value: 'delete',
                  child: Text(
                    context.localization.delete,
                  ),
                ),
              ],
        ),
      ],
    );
  }

  String _formatLastSeen(
    DateTime date,
  ) {
    final now = DateTime.now();
    final difference = now.difference(
      date,
    );

    if (difference.inMinutes < 1) return 'just now';
    if (difference.inMinutes < 60) return '${difference.inMinutes}m ago';
    if (difference.inHours < 24) return '${difference.inHours}h ago';
    return '${difference.inDays}d ago';
  }
}
