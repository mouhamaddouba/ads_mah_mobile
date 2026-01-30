import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';

import 'package:ads_mah_mobile/app/features/users/domain/entities/user_info.dart';
import 'package:ads_mah_mobile/app/features/users/presentation/users_info/widgets/user_info_widget.dart';

import '../../../../constants/chat_constants.dart';
import '../../providers/chat_details_controller_provider.dart';
import '../chat_details_message_bubble_widget.dart';

/// Displays the list of messages in the chat.
class ChatDetailsMessagesView extends ConsumerStatefulWidget {
  const ChatDetailsMessagesView({
    super.key,
  });

  @override
  ConsumerState<ChatDetailsMessagesView> createState() => _ChatDetailsMessagesViewState();
}

class _ChatDetailsMessagesViewState extends ConsumerState<ChatDetailsMessagesView> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    // Since reverse: true, maxScrollExtent is the TOP of the conversation (oldest messages)
    if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent - ChatConstants.fetchMoreThreshold) {
      ref
          .read(
        chatDetailsControllerProvider.notifier,
      )
          .fetchMoreMessages(
        onFailure: (
          message,
          type,
        ) async {
          // Failure handled by controller mostly, but we could show a snackbar here if needed
        },
      );
    }
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    // 💡 Auto-scroll to bottom when new messages arrive
    ref.listen(
      chatDetailsControllerProvider.select(
        (
          v,
        ) =>
            v.messages.length,
      ),
      (
        previous,
        next,
      ) {
        if (next > (previous ?? 0)) {
          // If a new message arrived and we are near the bottom (reverse: true, so near 0)
          if (_scrollController.hasClients && _scrollController.position.pixels < 100) {
            _scrollController.animateTo(
              0,
              duration: const Duration(
                milliseconds: ChatConstants.autoScrollAnimationDurationMilliseconds,
              ),
              curve: Curves.easeOut,
            );
          }
        }
      },
    );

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

    final isLoadMoreLoading = ref.watch(
      chatDetailsControllerProvider.select(
        (
          v,
        ) =>
            v.isLoadMoreLoading,
      ),
    );

    // Forces rebuild to update "time ago" texts in UserInfoWidget
    ref.watch(
      chatDetailsControllerProvider.select(
        (
          v,
        ) =>
            v.lastStatusUpdateAt,
      ),
    );

    // Build list with date separators
    final dateKeys = messagesByDate.keys.toList()..sort();

    return ListView.builder(
      controller: _scrollController,
      padding: const EdgeInsets.all(
        AppDimensions.marginOrPadding16,
      ),
      reverse: true,
      itemCount: dateKeys.length + (isLoadMoreLoading ? 2 : 1), // +1 for user info, +1 for loading spinner
      itemBuilder: (
        context,
        index,
      ) {
        // Since we are reversed, index 0 is at the bottom (newest message)
        // and index itemCount - 1 is at the top.

        // Absolute Top: User Info
        final userInfoIndex = dateKeys.length + (isLoadMoreLoading ? 1 : 0);
        if (index == userInfoIndex) {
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
            profilePictureUri: otherParty.profilePictureUri?.toServerUrl,
            lastSeenAt: otherParty.lastSeenAt,
            memberSince: otherParty.memberSince,
            isOnlineVisibilityActivated: false,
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

        // Just below User Info (if loading): Loading Spinner
        if (isLoadMoreLoading && index == dateKeys.length) {
          return const Padding(
            padding: EdgeInsets.symmetric(
              vertical: AppDimensions.marginOrPadding16,
            ),
            child: Center(
              child: SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                ),
              ),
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
          key: ValueKey(
            '${date.millisecondsSinceEpoch}_${dayMessages.length}',
          ),
          children: [
            // Date separator
            _buildDateSeparatorWidget(
              context,
              date,
            ),

            // Messages for this date (Oldest at the top of the group, Newest at the bottom)
            ...dayMessages.reversed.map(
              (
                message,
              ) =>
                  ChatDetailsMessageBubbleWidget(
                key: ValueKey(
                  message.id,
                ),
                message: message,
                isMe: message.senderId == currentUserId,
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildDateSeparatorWidget(
    BuildContext context,
    DateTime date,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: AppDimensions.marginOrPadding12,
      ),
      child: Center(
        child: AppContainerWidget(
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.marginOrPadding12,
            vertical: AppDimensions.marginOrPadding04,
          ),
          color: context.theme.colorScheme.surfaceContainerHighest,
          borderRadius: AppDimensions.radius12,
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
