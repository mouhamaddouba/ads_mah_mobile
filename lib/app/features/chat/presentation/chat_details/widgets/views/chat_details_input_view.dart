import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/utils/media/app_image_video_utils.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/generic/file_picker_sheet/file_picker_sheet_view.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_divider_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../providers/chat_details_controller_provider.dart';

/// Input field and send button for composing messages.
class ChatDetailsInputView extends HookConsumerWidget {
  const ChatDetailsInputView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final textController = useTextEditingController();
    final focusNode = useFocusNode();

    final chatState = ref.watch(chatDetailsControllerProvider);
    final canRequestReview = chatState.canRequestReview;
    final hasReviewPending = chatState.hasReviewPending;
    final canSubmitReview = chatState.canSubmitReview;
    final isSendingMessage = chatState.isSendingMessage;
    final isBlockedByMe = chatState.isBlockedByMe;
    final isBlockedByOther = chatState.isBlockedByOther;
    final isBlocked = isBlockedByMe || isBlockedByOther;
    final showReviewSection = chatState.showReviewSection;

    return Column(
      children: [
        // Divider
        AppDividerWidget(),

        // Content
        if (isBlocked)
          // Block notification
          AppContainerWidget(
            margin: const EdgeInsets.all(
              AppDimensions.marginOrPadding16,
            ),
            padding: const EdgeInsets.all(
              AppDimensions.marginOrPadding16,
            ),
            width: double.infinity,
            decoration: BoxDecoration(
              border: Border.all(
                color: context.theme.colorScheme.outlineVariant,
              ),
              borderRadius: BorderRadius.circular(
                AppDimensions.radius12,
              ),
            ),
            child: Row(
              children: [
                // Block icon
                Icon(
                  Icons.block,
                  color: context.theme.colorScheme.outline, // Grey icon
                  size: 40,
                ),

                // Space
                const Gap(
                  AppDimensions.marginOrPadding16,
                ),

                // Block text
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Status title
                      AppTextWidget(
                        (isBlockedByMe && isBlockedByOther)
                            ? context.localization.mutualBlock
                            : isBlockedByMe
                                ? context.localization.youBlockedUser
                                : context.localization.userBlockedYou,
                        fontWeight: FontWeight.bold,
                        fontSize: AppDimensions.fontSize16,
                      ),

                      // Space
                      const Gap(
                        4,
                      ),

                      // Reason description
                      AppTextWidget(
                        context.localization.cannotSendMessages,
                        textColor: context.theme.colorScheme.onSurfaceVariant,
                        fontSize: AppDimensions.fontSize14,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          )
        else
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppDimensions.marginOrPadding16,
              vertical: AppDimensions.marginOrPadding12,
            ),
            child: Row(
              children: [
                // 1. Plus button (Attachments) - Visual Right in RTL
                AppIconWidget(
                  onTap: () => _showAttachmentOptions(
                    context,
                    ref,
                  ),
                  iconData: Icons.add,
                  color: const Color(0xFF1F2937),
                  size: AppDimensions.iconSize24,
                  withBorder: true,
                  borderColor: const Color(0xFF1F2937),
                  borderWidth: AppDimensions.thickness01,
                  withBackground: true,
                  backgroundColor: Colors.white,
                  backgroundSize: AppDimensions.iconSize40,
                  backgroundRadius: AppDimensions.radius12,
                ),

                // Space between plus button and text field
                const Gap(
                  AppDimensions.marginOrPadding08,
                ),

                // 2. Text field - Middle
                Expanded(
                  child: AppTextFieldWidget(
                    textController: textController,
                    focusNode: focusNode,
                    minLines: 1,
                    maxLines: 4,
                    textInputAction: TextInputAction.send,
                    onChanged: (text) => ref
                        .read(
                          chatDetailsControllerProvider.notifier,
                        )
                        .onTextChanged(
                          text,
                        ),
                    onFieldSubmitted: (_) => _sendMessageWidget(
                      context,
                      ref,
                      textController,
                      focusNode,
                    ),
                    hintText: context.localization.writeYourMessage,
                    verticalPadding: AppDimensions.marginOrPadding08,
                    radius: AppDimensions.radius40,
                  ),
                ),

                // Space between text field and send button
                const Gap(
                  AppDimensions.marginOrPadding08,
                ),

                // 3. Send Button / Progress - Visual Left-Middle
                if (isSendingMessage)
                  AppProgressWidget(
                    size: AppDimensions.spinSize24,
                  )
                else
                  AppIconWidget(
                    iconData: Icons.send,
                    color: Colors.white,
                    size: AppDimensions.iconSize20,
                    withBackground: true,
                    backgroundColor: const Color(
                      0xFFEF4444,
                    ),
                    backgroundSize: AppDimensions.iconSize40,
                    backgroundRadius: AppDimensions.radius12,
                    onTap: () => _sendMessageWidget(
                      context,
                      ref,
                      textController,
                      focusNode,
                    ),
                  ),

                if (canRequestReview || hasReviewPending || canSubmitReview)
                  // Space between send button and star button
                  const Gap(
                    AppDimensions.marginOrPadding08,
                  ),

                // 4. Star Button (Review) - Visual Far Left in RTL
                if (canRequestReview || hasReviewPending || canSubmitReview)
                  AppIconWidget(
                    onTap: () {
                      if (hasReviewPending || canSubmitReview) {
                        ref.read(chatDetailsControllerProvider.notifier).toggleReviewSection();
                      } else {
                        _requestReview(
                          context,
                          ref,
                        );
                      }
                    },
                    iconData: (hasReviewPending || canSubmitReview)
                        ? (showReviewSection ? Icons.star_rounded : Icons.star_outline_rounded)
                        : Icons.star_border,
                    color: const Color(0xFFEF4444),
                    size: AppDimensions.iconSize24,
                    withBorder: true,
                    borderColor: const Color(0xFFEF4444),
                    borderWidth: AppDimensions.thickness01,
                    withBackground: true,
                    backgroundColor: Colors.white,
                    backgroundSize: AppDimensions.iconSize40,
                    backgroundRadius: AppDimensions.radius12,
                  ),
              ],
            ),
          ),
      ],
    );
  }

  void _requestReview(
    BuildContext context,
    WidgetRef ref,
  ) {
    final chatController = ref.read(
      chatDetailsControllerProvider.notifier,
    );
    chatController.requestReview(
      onFailure: (
        message,
        dialogType,
      ) async {
        await context.showAlertDialog(
          message: message,
          dialogTypeEnum: dialogType,
          onOk: () => context.pop(),
        );
      },
      onSuccess: () {
        context.showToast(
          context.localization.reviewRequestSent,
        );
      },
    );
  }

  void _sendMessageWidget(
    BuildContext context,
    WidgetRef ref,
    TextEditingController textController,
    FocusNode focusNode,
  ) {
    final text = textController.text.trim();
    if (text.isEmpty) return;

    final chatController = ref.read(
      chatDetailsControllerProvider.notifier,
    );
    chatController.sendTextMessage(
      content: text,
      onFailure: (
        message,
        dialogType,
      ) async {
        await context.showAlertDialog(
          message: message,
          dialogTypeEnum: dialogType,
          onOk: () => context.pop(),
        );
      },
    );

    textController.clear();
    focusNode.requestFocus();
  }

  Future<void> _showAttachmentOptions(
    BuildContext context,
    WidgetRef ref,
  ) async {
    await context.showAppModalBottomSheet(
      isScrollControlled: false,
      widget: FilePickerSheetView(
        withCropping: false,
        onFilesSelected: (
          List<XFile> files,
        ) async {
          if (files.isEmpty) {
            return;
          }

          if (files.length > 1) {
            // Handle multiple files if needed, or restrict to one.
            // For now, we only process the first file if multiple are selected.
            // You might want to show a toast or alert here.
          }

          final file = files.first;

          final controller = ref.read(
            chatDetailsControllerProvider.notifier,
          );

          await controller.sendImageMessage(
            imagePath: file.path,
            onFailure: (
              message,
              dialogType,
            ) async {
              await context.showAlertDialog(
                message: message,
                dialogTypeEnum: dialogType,
                onOk: () => context.pop(),
              );
            },
          );
        },
      ),
    );
  }

  void _pickImage(
    BuildContext context,
    WidgetRef ref,
    ImageSource source,
  ) async {
    final picker = ImagePicker();
    final image = await picker.pickImage(
      source: source,
    );

    if (image != null) {
      final controller = ref.read(
        chatDetailsControllerProvider.notifier,
      );
      await controller.sendImageMessage(
        imagePath: image.path,
        onFailure: (
          message,
          dialogType,
        ) async {
          await context.showAlertDialog(
            message: message,
            dialogTypeEnum: dialogType,
            onOk: () => context.pop(),
          );
        },
      );
    }
  }
}
