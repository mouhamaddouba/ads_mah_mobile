import 'package:ads_mah_mobile/app/core/extensions/colors_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/chat/domain/entities/chat_message.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';

/// Widget for a single message bubble.
class ChatDetailsMessageBubbleWidget extends StatelessWidget {
  final ChatMessage message;
  final bool isMe;

  const ChatDetailsMessageBubbleWidget({
    super.key,
    required this.message,
    required this.isMe,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: EdgeInsets.only(
          bottom: AppDimensions.marginOrPadding08,
          left: isMe
              ? AppDimensions.marginOrPadding40 + AppDimensions.marginOrPadding08
              : AppDimensions.zero,
          right: isMe
              ? AppDimensions.zero
              : AppDimensions.marginOrPadding40 + AppDimensions.marginOrPadding08,
        ),
        child: Column(
          crossAxisAlignment: isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          children: [
            // Message content
            Container(
              padding: message.type == ChatMessageType.image
                  ? EdgeInsets.zero
                  : const EdgeInsets.symmetric(
                      horizontal: AppDimensions.marginOrPadding12,
                      vertical: AppDimensions.marginOrPadding08,
                    ),
              decoration: BoxDecoration(
                color: isMe
                    ? context.theme.colorScheme.primary
                    : context.theme.colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(
                    AppDimensions.radius16,
                  ),
                  topRight: const Radius.circular(
                    AppDimensions.radius16,
                  ),
                  bottomLeft: isMe
                      ? const Radius.circular(
                          AppDimensions.radius16,
                        )
                      : const Radius.circular(
                          AppDimensions.radius04,
                        ),
                  bottomRight: isMe
                      ? const Radius.circular(
                          AppDimensions.radius04,
                        )
                      : const Radius.circular(
                          AppDimensions.radius16,
                        ),
                ),
              ),
              child: message.type == ChatMessageType.image
                  ? _buildImageMessage(
                      context,
                    )
                  : _buildTextMessage(
                      context,
                    ),
            ),

            Gap(
              AppDimensions.marginOrPadding04,
            ),

            // Time and read status
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  DateFormat(
                    'HH:mm',
                  ).format(
                    message.createdAt,
                  ),
                  style: context.theme.textTheme.bodySmall?.copyWith(
                    color: context.theme.colorScheme.onSurface.applyOpacity(
                      value: AppConstants.opacity_05,
                    ),
                    fontSize: AppDimensions.fontSize10,
                  ),
                ),
                if (isMe) ...[
                  // Space
                  Gap(
                    AppDimensions.marginOrPadding04,
                  ),

                  // Status
                  Icon(
                    message.isRead ? Icons.done_all : Icons.done,
                    size: AppDimensions.iconSize14,
                    color: message.isRead
                        ? context.theme.colorScheme.primary
                        : context.theme.colorScheme.onSurface.applyOpacity(
                            value: AppConstants.opacity_05,
                          ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextMessage(
    BuildContext context,
  ) {
    return Text(
      message.content,
      style: context.theme.textTheme.bodyMedium?.copyWith(
        color: isMe ? context.theme.colorScheme.onPrimary : context.theme.colorScheme.onSurface,
      ),
    );
  }

  Widget _buildImageMessage(
    BuildContext context,
  ) {
    return ClipRRect(
      borderRadius: BorderRadius.only(
        topLeft: const Radius.circular(
          AppDimensions.radius16,
        ),
        topRight: const Radius.circular(
          AppDimensions.radius16,
        ),
        bottomLeft: isMe
            ? const Radius.circular(
                AppDimensions.radius16,
              )
            : const Radius.circular(
                AppDimensions.radius04,
              ),
        bottomRight: isMe
            ? const Radius.circular(
                AppDimensions.radius04,
              )
            : const Radius.circular(
                AppDimensions.radius16,
              ),
      ),
      child: CachedNetworkImage(
        imageUrl: message.imageUrl ?? '',
        width: AppDimensions.width200,
        fit: BoxFit.cover,
        placeholder:
            (
              BuildContext context,
              String url,
            ) => Container(
              width: AppDimensions.width200,
              height: AppDimensions.height150,
              color: context.theme.colorScheme.surfaceContainerHighest,
              child: const Center(
                child: CircularProgressIndicator(),
              ),
            ),
        errorWidget:
            (
              BuildContext context,
              String url,
              Object error,
            ) => Container(
              width: AppDimensions.width200,
              height: AppDimensions.height150,
              color: context.theme.colorScheme.surfaceContainerHighest,
              child: const Icon(
                Icons.broken_image,
              ),
            ),
      ),
    );
  }
}
