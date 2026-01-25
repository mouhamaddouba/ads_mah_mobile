import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/widget_ref_extensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_back_widget.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/chat/presentation/chat/providers/chat_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

/// App bar view for the chat list screen.
class ChatAppBarView extends ConsumerWidget {
  const ChatAppBarView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    // Watch relevant state
    final isSelectionMode = ref.watch(
      chatControllerProvider.select(
        (value) => value.isSelectionMode,
      ),
    );
    final selectedCount = ref.watch(
      chatControllerProvider.select(
        (value) => value.selectedChatIds.length,
      ),
    );
    final isAllSelected = ref.watch(
      chatControllerProvider.select(
        (value) => value.isAllSelected,
      ),
    );

    // If NOT in selection mode, return normal app bar
    if (!isSelectionMode) {
      return Row(
        children: [
          // Back
          const AppBackWidget(),

          // Title
          Expanded(
            child: AppTextWidget(
              context.localization.messages,
              textAlign: TextAlign.start,
              fontSize: context.theme.textTheme.headlineSmall!.fontSize!,
              textColor: context.theme.textTheme.headlineSmall!.color,
              fontWeight: context.theme.textTheme.headlineSmall!.fontWeight!,
            ),
          ),

          // Select Action
          TextButton(
            onPressed: () {
              ref.read(chatControllerProvider.notifier).toggleSelectionMode();
            },
            child: AppTextWidget(
              context.localization.choose, // Using 'choose' as proxy for Select
              textColor: context.theme.colorScheme.primary,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      );
    }

    // SELECTION MODE UI
    return Row(
      children: [
        // Cancel / Close
        IconButton(
          onPressed: () {
            ref.read(chatControllerProvider.notifier).toggleSelectionMode();
          },
          icon: Icon(
            Icons.close,
            color: context.theme.colorScheme.onSurface,
          ),
        ),

        // Title (Count)
        Expanded(
          child: AppTextWidget(
            '$selectedCount', // Showing custom count
            textAlign: TextAlign.start,
            fontSize: context.theme.textTheme.headlineSmall!.fontSize!,
            textColor: context.theme.textTheme.headlineSmall!.color,
            fontWeight: FontWeight.bold,
          ),
        ),

        // Select All Checkbox/Button
        IconButton(
          onPressed: () {
            ref.read(chatControllerProvider.notifier).selectAllChats();
          },
          icon: Icon(
            isAllSelected ? Icons.deselect : Icons.select_all,
            color: context.theme.colorScheme.primary,
          ),
          tooltip: isAllSelected ? 'Deselect All' : 'Select All',
        ),

        // Delete Action
        if (selectedCount > 0)
          IconButton(
            onPressed: () async {
              // Confirm deletion
              await context.showAlertDialog(
                message: context.localization.areYouSureToDelete,
                dialogTypeEnum: DialogTypeEnum.warning,
                onCancel: () {
                  context.pop();
                },
                onOk: () async {
                  context.pop();
                  await ref.showLoading(
                    () async {
                      await ref
                          .read(
                            chatControllerProvider.notifier,
                          )
                          .deleteSelectedChats(
                            onFailure: (message, type) async {
                              await context.showAlertDialog(
                                message: message,
                                dialogTypeEnum: type,
                                onOk: () => context.pop(),
                              );
                            },
                            onSuccess: () {},
                          );
                    },
                  );
                },
              );
            },
            icon: const Icon(
              Icons.delete_outline,
              color: Colors.red,
            ),
          ),
      ],
    );
  }
}
