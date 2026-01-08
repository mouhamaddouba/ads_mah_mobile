import 'package:ads_mah_mobile/app/core/extensions/colors_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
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

    final isSendingMessage = ref.watch(
      chatDetailsControllerProvider.select(
        (
          value,
        ) => value.isSendingMessage,
      ),
    );

    final canRequestReview = ref.watch(
      chatDetailsControllerProvider.select(
        (
          value,
        ) => value.canRequestReview,
      ),
    );

    return Container(
      padding: const EdgeInsets.all(
        AppDimensions.marginOrPadding12,
      ),
      decoration: BoxDecoration(
        color: context.theme.colorScheme.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.applyOpacity(
              value: AppConstants.opacity_01 / 2, // 0.05
            ),
            blurRadius: AppDimensions.radius10,
            offset: const Offset(
              AppDimensions.zero,
              -AppDimensions.offset02,
            ),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          children: [
            // Request review button (for vendor)
            if (canRequestReview)
              IconButton(
                onPressed: () => _requestReview(
                  context,
                  ref,
                ),
                icon: Icon(
                  Icons.star_outline,
                  color: context.theme.colorScheme.primary,
                ),
                tooltip: context.localization.requestReview,
              ),

            // Attachment button
            IconButton(
              onPressed: () => _showAttachmentOptions(
                context,
                ref,
              ),
              icon: Icon(
                Icons.add,
                color: context.theme.colorScheme.onSurface.applyOpacity(
                  value: AppConstants.opacity_06,
                ),
              ),
            ),

            // Text field
            Expanded(
              child: TextField(
                controller: textController,
                focusNode: focusNode,
                decoration: InputDecoration(
                  hintText: context.localization.writeYourMessage,
                  hintStyle: context.theme.textTheme.bodyMedium?.copyWith(
                    color: context.theme.colorScheme.onSurface.applyOpacity(
                      value: AppConstants.opacity_05,
                    ),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(
                      AppDimensions.radius24,
                    ),
                    borderSide: BorderSide.none,
                  ),
                  filled: true,
                  fillColor: context.theme.colorScheme.surfaceContainerHighest,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: AppDimensions.marginOrPadding16,
                    vertical: AppDimensions.marginOrPadding08,
                  ),
                ),
                maxLines: 4,
                minLines: 1,
                textInputAction: TextInputAction.send,
                onChanged:
                    (
                      text,
                    ) {
                      final controller = ref.read(
                        chatDetailsControllerProvider.notifier,
                      );
                      controller.onTextChanged(
                        text,
                      );
                    },
                onSubmitted:
                    (
                      _,
                    ) => _sendMessage(
                      context,
                      ref,
                      textController,
                    ),
              ),
            ),

            Gap(
              AppDimensions.marginOrPadding08,
            ),

            // Send button
            IconButton(
              onPressed: isSendingMessage
                  ? null
                  : () => _sendMessage(
                      context,
                      ref,
                      textController,
                    ),
              icon: isSendingMessage
                  ? const SizedBox(
                      width: AppDimensions.circleSize20,
                      height: AppDimensions.circleSize20,
                      child: CircularProgressIndicator(
                        strokeWidth: AppDimensions.thickness02,
                      ),
                    )
                  : Icon(
                      Icons.send,
                      color: context.theme.colorScheme.primary,
                    ),
            ),
          ],
        ),
      ),
    );
  }

  void _sendMessage(
    BuildContext context,
    WidgetRef ref,
    TextEditingController textController,
  ) {
    final text = textController.text.trim();
    if (text.isEmpty) return;

    final chatController = ref.read(
      chatDetailsControllerProvider.notifier,
    );
    chatController.sendTextMessage(
      content: text,
      onFailure:
          (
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
  }

  void _showAttachmentOptions(
    BuildContext context,
    WidgetRef ref,
  ) {
    showModalBottomSheet(
      context: context,
      builder:
          (
            context,
          ) => SafeArea(
            child: Wrap(
              children: [
                ListTile(
                  leading: const Icon(
                    Icons.camera_alt,
                  ),
                  title: Text(
                    context.localization.camera,
                  ),
                  onTap: () {
                    context.pop();
                    _pickImage(
                      context,
                      ref,
                      ImageSource.camera,
                    );
                  },
                ),
                ListTile(
                  leading: const Icon(
                    Icons.photo_library,
                  ),
                  title: Text(
                    context.localization.gallery,
                  ),
                  onTap: () {
                    context.pop();
                    _pickImage(
                      context,
                      ref,
                      ImageSource.gallery,
                    );
                  },
                ),
              ],
            ),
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
      controller.sendImageMessage(
        imagePath: image.path,
        onFailure:
            (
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

  void _requestReview(
    BuildContext context,
    WidgetRef ref,
  ) {
    final controller = ref.read(
      chatDetailsControllerProvider.notifier,
    );
    controller.requestReview(
      onFailure:
          (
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
}
