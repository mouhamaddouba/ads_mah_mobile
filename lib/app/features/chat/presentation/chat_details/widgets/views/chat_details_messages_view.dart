import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';

import 'package:ads_mah_mobile/app/features/users/domain/entities/user_info.dart';
import 'package:ads_mah_mobile/app/features/users/presentation/users_info/widgets/user_info_widget.dart';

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
    final currentUserId = ref.watch(
      chatDetailsControllerProvider.select(
        (
          value,
        ) =>
            value.currentUserId,
      ),
    );

    final messagesByDate = ref.watch(
      chatDetailsControllerProvider.select(
        (
          value,
        ) =>
            value.messagesByDate,
      ),
    );

    // Build list with date separators
    final dateKeys = messagesByDate.keys.toList()..sort();

    return ListView.builder(
      key: ValueKey(
        dateKeys.length,
      ),
      padding: EdgeInsets.all(
        AppDimensions.marginOrPadding16,
      ),
      reverse: true,
      itemCount: dateKeys.length + 1, // +1 for user info
      itemBuilder: (
        context,
        index,
      ) {
        // Since we are reversed, index 0 is at the bottom (newest message)
        // and index itemCount - 1 is at the top (user info).
        if (index == dateKeys.length) {
          final state = ref.read(
            chatDetailsControllerProvider,
          );
          final chat = state.chat;
          final currentUserId = state.currentUserId;
          final otherParty = chat?.getOtherParty(
            currentUserId,
          );

          if (otherParty == null) return const SizedBox.shrink();

          // Map ChatMember to UserInfo for UserInfoWidget
          final userInfo = UserInfo(
            id: otherParty.id,
            username: otherParty.username,
            profilePictureUri: otherParty.profilePictureUri,
            lastSeenAt: otherParty.lastSeenAt,
            memberSince: otherParty.memberSince,
            isOnlineVisibilityActivated: true,
          );

          return Padding(
            padding: const EdgeInsets.only(
              bottom: AppDimensions.marginOrPadding24,
            ),
            child: UserInfoWidget(
              isCurrentUser: false,
              userInfo: userInfo,
              isWithBorder: true,
              isWithGoToUserProfile: true,
              isWithMemberSince: true,
              isWithLastSeenAt: true,
            ),
          );
        }

        // Safety check to prevent RangeError
        if (index >= dateKeys.length) {
          return const SizedBox.shrink();
        }

        final reversedIndex = dateKeys.length - 1 - index;
        final date = dateKeys[reversedIndex];
        final dayMessages = messagesByDate[date]!;

        return Column(
          key: ValueKey(date),
          children: [
            // Date separator
            _buildDateSeparator(
              context,
              date,
            ),

            // Messages for this date (Oldest at the top of the group, Newest at the bottom)
            ...dayMessages.reversed.map(
              (
                message,
              ) =>
                  ChatDetailsMessageBubbleWidget(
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
          child: AppTextWidget(
            _getDateText(context, date),
            textColor: context.theme.colorScheme.onSurfaceVariant,
            fontSize: AppDimensions.fontSize12,
          ),
        ),
      ),
    );
  }

  String _getDateText(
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

    if (date == today) {
      return context.localization.today;
    } else if (date == yesterday) {
      return context.localization.yesterday;
    } else {
      return DateFormat(
        'dd/MM/yyyy',
      ).format(
        date,
      );
    }
  }
}
