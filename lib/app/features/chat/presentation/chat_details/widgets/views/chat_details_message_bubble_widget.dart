import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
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
          left: isMe ? 48 : 0,
          right: isMe ? 0 : 48,
        ),
        child: Column(
          crossAxisAlignment:
              isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          children: [
            // Message content
            Container(
              padding: message.type == ChatMessageType.image
                  ? EdgeInsets.zero
                  : const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
              decoration: BoxDecoration(
                color: isMe
                    ? context.theme.colorScheme.primary
                    : context.theme.colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(
                    16,
                  ),
                  topRight: const Radius.circular(
                    16,
                  ),
                  bottomLeft: isMe
                      ? const Radius.circular(
                          16,
                        )
                      : const Radius.circular(
                          4,
                        ),
                  bottomRight: isMe
                      ? const Radius.circular(
                          4,
                        )
                      : const Radius.circular(
                          16,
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
                    color: context.theme.colorScheme.onSurface.withOpacity(
                      0.5,
                    ),
                    fontSize: 11,
                  ),
                ),
                if (isMe) ...[
                  Gap(
                    AppDimensions.marginOrPadding04,
                  ),
                  Icon(
                    message.isRead ? Icons.done_all : Icons.done,
                    size: 14,
                    color: message.isRead
                        ? context.theme.colorScheme.primary
                        : context.theme.colorScheme.onSurface.withOpacity(
                            0.5,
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
        color: isMe
            ? context.theme.colorScheme.onPrimary
            : context.theme.colorScheme.onSurface,
      ),
    );
  }

  Widget _buildImageMessage(
    BuildContext context,
  ) {
    return ClipRRect(
      borderRadius: BorderRadius.only(
        topLeft: const Radius.circular(
          16,
        ),
        topRight: const Radius.circular(
          16,
        ),
        bottomLeft: isMe
            ? const Radius.circular(
                16,
              )
            : const Radius.circular(
                4,
              ),
        bottomRight: isMe
            ? const Radius.circular(
                4,
              )
            : const Radius.circular(
                16,
              ),
      ),
      child: CachedNetworkImage(
        imageUrl: message.imageUrl ?? '',
        width: 200,
        fit: BoxFit.cover,
        placeholder: (
          context,
          url,
        ) =>
            Container(
          width: 200,
          height: 150,
          color: context.theme.colorScheme.surfaceContainerHighest,
          child: const Center(
            child: CircularProgressIndicator(),
          ),
        ),
        errorWidget: (
          context,
          url,
          error,
        ) =>
            Container(
          width: 200,
          height: 150,
          color: context.theme.colorScheme.surfaceContainerHighest,
          child: const Icon(
            Icons.broken_image,
          ),
        ),
      ),
    );
  }
}
