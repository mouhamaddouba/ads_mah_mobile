import 'package:ads_mah_mobile/app/core/extensions/colors_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';

import '../../providers/chat_details_controller_provider.dart';
import '../chat_details_message_bubble_widget.dart';

/// Displays the list of messages in the chat.
class ChatDetailsMessagesView extends ConsumerWidget {
  const ChatDetailsMessagesView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final messages = ref.watch(
      chatDetailsControllerProvider.select(
        (
          value,
        ) => value.messages,
      ),
    );

    final currentUserId = ref.watch(
      chatDetailsControllerProvider.select(
        (
          value,
        ) => value.currentUserId,
      ),
    );

    final messagesByDate = ref.watch(
      chatDetailsControllerProvider.select(
        (
          value,
        ) => value.messagesByDate,
      ),
    );

    if (messages.isEmpty) {
      return Center(
        child: Text(
          context.localization.noMessages,
          style: context.theme.textTheme.bodyMedium?.copyWith(
            color: context.theme.colorScheme.onSurface.applyOpacity(
              value: AppConstants.opacity_05,
            ),
          ),
        ),
      );
    }

    // Build list with date separators
    final dateKeys = messagesByDate.keys.toList()..sort();

    return ListView.builder(
      padding: EdgeInsets.all(
        AppDimensions.marginOrPadding16,
      ),
      reverse: true,
      itemCount: dateKeys.length,
      itemBuilder:
          (
            context,
            dateIndex,
          ) {
            final reversedIndex = dateKeys.length - 1 - dateIndex;
            final date = dateKeys[reversedIndex];
            final dayMessages = messagesByDate[date]!;

            return Column(
              children: [
                // Date separator
                _buildDateSeparator(
                  context,
                  date,
                ),

                // Messages for this date
                ...dayMessages.map(
                  (
                    message,
                  ) => ChatDetailsMessageBubbleWidget(
                    message: message,
                    isMe: message.senderId == currentUserId,
                  ),
                ),
              ],
            );
          },
    );
  }

  Widget _buildDateSeparator(
    BuildContext context,
    DateTime date,
  ) {
    final now = DateTime.now();
    final today = DateTime(
      now.year,
      now.month,
      now.day,
    );
    final yesterday = today.subtract(
      const Duration(
        days: 1,
      ),
    );

    String dateText;
    if (date == today) {
      dateText = context.localization.today;
    } else if (date == yesterday) {
      dateText = context.localization.yesterday;
    } else {
      dateText =
          DateFormat(
            'dd/MM/yyyy',
          ).format(
            date,
          );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: AppDimensions.marginOrPadding12,
      ),
      child: Center(
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.marginOrPadding12,
            vertical: AppDimensions.marginOrPadding04,
          ),
          decoration: BoxDecoration(
            color: context.theme.colorScheme.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(
              AppDimensions.radius12,
            ),
          ),
          child: Text(
            dateText,
            style: context.theme.textTheme.bodySmall?.copyWith(
              color: context.theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ),
      ),
    );
  }
}
