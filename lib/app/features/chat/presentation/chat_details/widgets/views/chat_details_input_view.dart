import 'package:ads_mah_mobile/app/core/extensions/colors_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/utils/media/app_image_video_utils.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:ads_mah_mobile/app/features/generic/file_picker_sheet/file_picker_sheet_view.dart';
import 'package:ads_mah_mobile/app/features/profile/presentation/widgets/views/profile_image_add_view.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_divider_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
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
        ) =>
            value.isSendingMessage,
      ),
    );

    return Column(
      children: [
        // Divider
        AppDividerWidget(),

        // Field
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.marginOrPadding16,
            vertical: AppDimensions.marginOrPadding12,
          ),
          child: Row(
            children: [
              // Plus button for attachments
              AppIconWidget(
                onTap: () => _showAttachmentOptions(
                  context,
                  ref,
                ),
                iconData: Icons.add,
                color: context.theme.colorScheme.outline,
                size: AppDimensions.iconSize24,
                withBorder: true,
                borderColor: context.theme.colorScheme.outline,
                borderWidth: AppDimensions.thickness_1_5,
                withBackground: true,
                backgroundColor: context.theme.colorScheme.surface,
                backgroundSize: AppDimensions.iconSize40,
                backgroundPadding: AppDimensions.marginOrPadding04,
                backgroundRadius: AppDimensions.radius08,
              ),

              const Gap(
                AppDimensions.marginOrPadding12,
              ),

              // Text field
              Expanded(
                child: AppTextFieldWidget(
                  textController: textController,
                  focusNode: focusNode,
                  minLines: 1,
                  maxLines: 4,
                  textInputAction: TextInputAction.send,
                  onChanged: (text) => ref.read(chatDetailsControllerProvider.notifier).onTextChanged(text),
                  onFieldSubmitted: (_) => _sendMessage(
                    context,
                    ref,
                    textController,
                  ),
                  hintText: context.localization.writeYourMessage,
                  verticalPadding: AppDimensions.marginOrPadding08,
                ),
              ),

              const Gap(
                AppDimensions.marginOrPadding12,
              ),

              // Sending
              if (isSendingMessage)
                AppProgressWidget(
                  size: AppDimensions.spinSize24,
                ),

              // Send button
              if (!isSendingMessage)
                AppIconWidget(
                  iconData: Icons.send,
                  color: context.theme.colorScheme.onPrimary,
                  size: AppDimensions.iconSize24,
                  withBackground: true,
                  backgroundColor: context.theme.colorScheme.primary,
                  backgroundSize: AppDimensions.iconSize40,
                  backgroundPadding: AppDimensions.marginOrPadding04,
                  backgroundRadius: AppDimensions.iconSize40,
                  onTap: isSendingMessage
                      ? null
                      : () => _sendMessage(
                            context,
                            ref,
                            textController,
                          ),
                ),
            ],
          ),
        ),
      ],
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
  }

  Future<void> _showAttachmentOptions(
    BuildContext context,
    WidgetRef ref,
  ) async {
    await context.showAppModalBottomSheet(
      isScrollControlled: false,
      widget: FilePickerSheetView(
        onFilesSelected: (
          List<XFile> files,
        ) async {
          if (files.length > 1) {
            return;
          }

          final edited = files.first;

          final cropped = await AppImageVideoUtils.cropImageWithImageCropper(
            file: edited,
          );

          if (cropped == null) {
            context.showToast(
              context.localization.someErrorHappened,
            );

            return;
          }

          final croppedXFile = XFile(
            cropped.path,
          );

          // final controller = ref.read(
          //   profileControllerProvider.notifier,
          // );
          // await controller.updateProfilePicture(
          //   context: context,
          //   xFile: croppedXFile,
          // );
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
      controller.sendImageMessage(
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
