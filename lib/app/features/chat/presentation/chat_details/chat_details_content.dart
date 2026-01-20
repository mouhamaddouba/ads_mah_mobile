import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'providers/chat_details_controller_provider.dart';
import 'widgets/views/chat_details_ad_summary_view.dart';
import 'widgets/views/chat_details_input_view.dart';
import 'widgets/views/chat_details_messages_view.dart';
import 'widgets/views/chat_details_review_view.dart';
import 'widgets/views/chat_details_typing_indicator_view.dart';

/// Content widget for the chat details screen.
class ChatDetailsContent extends ConsumerWidget {
  final int chatId;

  const ChatDetailsContent({
    super.key,
    required this.chatId,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isLoading = ref.watch(
      chatDetailsControllerProvider.select(
        (
          value,
        ) =>
            value.isLoading,
      ),
    );

    final showReviewSection = ref.watch(
      chatDetailsControllerProvider.select(
        (
          value,
        ) =>
            value.showReviewSection,
      ),
    );

    // Loading state
    if (isLoading) {
      return const Center(
        child: AppProgressWidget(),
      );
    }

    return Column(
      children: [
        // Ad summary
        ChatDetailsAdSummaryView(
          chatId: chatId,
        ),

        // Messages list
        const Expanded(
          child: ChatDetailsMessagesView(),
        ),

        // Typing indicator
        const ChatDetailsTypingIndicatorView(),

        // Review section (when visible)
        if (showReviewSection) const ChatDetailsReviewView(),

        // Message input
        const ChatDetailsInputView(),
      ],
    );
  }
}
