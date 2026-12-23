import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/widget_ref_extensions.dart';
import 'package:ads_mah_mobile/app/core/motion/app_count_up_text.dart';
import 'package:ads_mah_mobile/app/core/motion/app_motion.dart';
import 'package:ads_mah_mobile/app/core/motion/app_pressable.dart';
import 'package:ads_mah_mobile/app/features/chat/presentation/chat/providers/chat_controller_provider.dart';
import 'package:ads_mah_mobile/app/features/chat/presentation/widgets/chat_texts.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_back_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

/// App bar of the chat list: a large calm title with a live summary, and a selection mode
/// that slides in over it.
class ChatAppBarView extends ConsumerWidget {
  const ChatAppBarView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isSelectionMode = ref.watch(
      chatControllerProvider.select((value) => value.isSelectionMode),
    );

    return AnimatedSwitcher(
      duration: AppMotion.medium,
      switchInCurve: AppMotion.emphasized,
      switchOutCurve: AppMotion.emphasizedAccelerate,
      transitionBuilder: (child, animation) => FadeTransition(
        opacity: animation,
        child: SlideTransition(
          position: Tween(begin: const Offset(0, -0.25), end: Offset.zero).animate(animation),
          child: child,
        ),
      ),
      child: isSelectionMode ? const _SelectionBar(key: ValueKey('select')) : const _TitleBar(key: ValueKey('title')),
    );
  }
}

class _TitleBar extends ConsumerWidget {
  const _TitleBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scheme = context.theme.colorScheme;
    final texts = ChatTexts.of(context);
    final count = ref.watch(chatControllerProvider.select((value) => value.chats.length));
    final unread = ref.watch(chatControllerProvider.select((value) => value.totalUnreadCount));
    final isLoading = ref.watch(chatControllerProvider.select((value) => value.isLoading));

    return Row(
      children: [
        const AppBackWidget(),
        const SizedBox(width: 4),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                context.localization.messages,
                style: TextStyle(fontSize: 26, height: 1.25, fontWeight: FontWeight.w800, color: scheme.onSurface),
              ),
              AnimatedOpacity(
                duration: AppMotion.medium,
                opacity: isLoading || count == 0 ? 0 : 1,
                child: Row(
                  children: [
                    AppCountUpText(
                                            value: count,
                                            format: (v) => v.round().toString(),
                      style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: scheme.onSurface.withValues(alpha: 0.5)),
                    ),
                    Text(
                      ' ${texts.conversations}  ·  ',
                      style: TextStyle(fontSize: 13, color: scheme.onSurface.withValues(alpha: 0.5)),
                    ),
                    if (unread > 0) ...[
                      AppCountUpText(
                        value: unread,
                        format: (v) => v.round().toString(),
                        style: TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: scheme.primary),
                      ),
                      Text(
                        ' ${texts.unread}',
                        style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: scheme.primary),
                      ),
                    ] else
                      Text(
                        texts.allCaughtUp,
                        style: TextStyle(fontSize: 13, color: scheme.onSurface.withValues(alpha: 0.5)),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
        if (count > 0)
          _SoftPillButton(
            label: texts.select,
            onTap: () => ref.read(chatControllerProvider.notifier).toggleSelectionMode(),
          ),
      ],
    );
  }
}

class _SelectionBar extends ConsumerWidget {
  const _SelectionBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scheme = context.theme.colorScheme;
    final texts = ChatTexts.of(context);
    final selectedCount = ref.watch(chatControllerProvider.select((value) => value.selectedChatIds.length));
    final isAllSelected = ref.watch(chatControllerProvider.select((value) => value.isAllSelected));

    return Row(
      children: [
        _SoftPillButton(
          label: texts.done,
          onTap: () => ref.read(chatControllerProvider.notifier).toggleSelectionMode(),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Row(
            children: [
              AppCountUpText(
                value: selectedCount,
                format: (v) => v.round().toString(),
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: scheme.onSurface),
              ),
              Text(
                ' ${texts.selected}',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: scheme.onSurface.withValues(alpha: 0.55)),
              ),
            ],
          ),
        ),
        IconButton(
          onPressed: () => ref.read(chatControllerProvider.notifier).selectAllChats(),
          icon: AnimatedSwitcher(
            duration: AppMotion.quick,
            child: Icon(
              isAllSelected ? Icons.deselect_rounded : Icons.select_all_rounded,
              key: ValueKey(isAllSelected),
              color: scheme.primary,
            ),
          ),
        ),
        AnimatedScale(
          duration: AppMotion.medium,
          curve: AppMotion.softBack,
          scale: selectedCount > 0 ? 1 : 0,
          child: IconButton(
            onPressed: selectedCount == 0
                ? null
                : () async {
                    await context.showAlertDialog<void>(
                      message: context.localization.areYouSureToDelete,
                      dialogTypeEnum: DialogTypeEnum.warning,
                      onCancel: () {
                        context.pop();
                      },
                      onOk: () async {
                        context.pop();
                        await ref.showLoading(
                          () async {
                            await ref.read(chatControllerProvider.notifier).deleteSelectedChats(
                                  onFailure: (message, type) async {
                                    await context.showAlertDialog<void>(
                                      message: message,
                                      dialogTypeEnum: type,
                                    );
                                  },
                                  onSuccess: () {},
                                );
                          },
                        );
                      },
                    );
                  },
            icon: Icon(Icons.delete_outline_rounded, color: scheme.error),
          ),
        ),
      ],
    );
  }
}

class _SoftPillButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const _SoftPillButton({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return AppPressable(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: scheme.primary.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: scheme.primary),
        ),
      ),
    );
  }
}
