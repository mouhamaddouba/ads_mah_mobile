import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/motion/app_motion.dart';
import 'package:ads_mah_mobile/app/core/motion/app_pressable.dart';
import 'package:ads_mah_mobile/app/features/chat/domain/entities/chat.dart';
import 'package:ads_mah_mobile/app/features/chat/domain/entities/chat_message.dart';
import 'package:ads_mah_mobile/app/features/chat/presentation/chat/providers/chat_controller_provider.dart';
import 'package:ads_mah_mobile/app/features/chat/presentation/chat/routing/chat_routing.dart';
import 'package:ads_mah_mobile/app/features/chat/presentation/widgets/chat_image_path.dart';
import 'package:ads_mah_mobile/app/features/chat/presentation/widgets/chat_read_ticks_widget.dart';
import 'package:ads_mah_mobile/app/features/chat/presentation/widgets/chat_texts.dart';
import 'package:ads_mah_mobile/app/features/chat/presentation/widgets/chat_typing_dots_widget.dart';
import 'package:ads_mah_mobile/app/features/users/presentation/users_info/widgets/user_initials_avatar_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:ads_mah_mobile/l10n/providers/locale_name_provider.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';

/// One conversation in the list: who, what was last said, and which ad it is about.
class ChatWidget extends ConsumerWidget {
  final Chat chat;

  const ChatWidget({
    super.key,
    required this.chat,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final scheme = context.theme.colorScheme;
    final texts = ChatTexts.of(context);
    final localeKey = ref.watch(localeNameProvider);

    final currentUserId = ref.watch(
      chatControllerProvider.select((value) => value.currentUserId),
    );
    final isSelectionMode = ref.watch(
      chatControllerProvider.select((value) => value.isSelectionMode),
    );
    final isSelected = ref.watch(
      chatControllerProvider.select((value) => value.selectedChatIds.contains(chat.id)),
    );

    final otherParty = chat.getOtherParty(currentUserId);
    final name = otherParty.fullName.isNotEmpty ? otherParty.fullName : otherParty.username;
    final hasUnread = chat.unreadCount > 0;
    final lastMessage = chat.lastMessage;
    final isMine = lastMessage != null && lastMessage.senderId == currentUserId;

    var lastMessageText = '';
    if (lastMessage != null) {
      lastMessageText = lastMessage.type == ChatMessageType.image ? context.localization.image : lastMessage.content;
    }

    final content = AnimatedContainer(
      duration: AppMotion.medium,
      curve: AppMotion.emphasized,
      padding: const EdgeInsetsDirectional.fromSTEB(12, 12, 12, 12),
      decoration: BoxDecoration(
        color: isSelected ? scheme.primary.withValues(alpha: 0.08) : Colors.transparent,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        children: [
          // Selection check
          AnimatedSize(
            duration: AppMotion.medium,
            curve: AppMotion.emphasized,
            child: isSelectionMode
                ? Padding(
                    padding: const EdgeInsetsDirectional.only(end: 12),
                    child: _SelectionCheck(selected: isSelected),
                  )
                : const SizedBox(height: 24),
          ),

          // Avatar
          UserInitialsAvatarWidget(
            name: name,
            pictureUri: chatImagePath(otherParty.profilePictureUri),
            size: 52,
            isOnline: otherParty.isOnline && !otherParty.blockedCurrentUser,
          ),

          const SizedBox(width: 14),

          // Texts
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                // Name and time
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 16,
                          height: 1.3,
                          fontWeight: hasUnread ? FontWeight.w800 : FontWeight.w700,
                          color: scheme.onSurface,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      _timeLabel(context, lastMessage?.createdAt ?? chat.updatedAt, localeKey),
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: hasUnread ? FontWeight.w700 : FontWeight.w500,
                        color: hasUnread ? scheme.primary : scheme.onSurface.withValues(alpha: 0.45),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 2),

                // Last message or typing
                Row(
                  children: [
                    Expanded(
                      child: AnimatedSwitcher(
                        duration: AppMotion.medium,
                        switchInCurve: AppMotion.emphasized,
                        switchOutCurve: AppMotion.emphasizedAccelerate,
                        layoutBuilder: (current, previous) => Stack(
                          alignment: AlignmentDirectional.centerStart,
                          children: [...previous, if (current != null) current],
                        ),
                        transitionBuilder: (child, animation) => FadeTransition(
                          opacity: animation,
                          child: SlideTransition(
                            position: Tween(begin: const Offset(0, 0.35), end: Offset.zero).animate(animation),
                            child: child,
                          ),
                        ),
                        child: chat.isOtherPartyTyping
                            ? Row(
                                key: const ValueKey('typing'),
                                children: [
                                  ChatTypingDotsWidget(color: scheme.primary, dotSize: 5, spacing: 3),
                                  const SizedBox(width: 8),
                                  Text(
                                    context.localization.typing,
                                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: scheme.primary),
                                  ),
                                ],
                              )
                            : Row(
                                key: const ValueKey('message'),
                                children: [
                                  if (isMine) ...[
                                    ChatReadTicksWidget(
                                      status: lastMessage.isRead ? MessageStatus.seen : MessageStatus.sent,
                                      color: scheme.onSurface.withValues(alpha: 0.5),
                                      readColor: scheme.primary,
                                      size: 14,
                                    ),
                                    const SizedBox(width: 6),
                                  ],
                                  if (lastMessage?.type == ChatMessageType.image) ...[
                                    Icon(Icons.photo_outlined, size: 16, color: scheme.onSurface.withValues(alpha: 0.5)),
                                    const SizedBox(width: 4),
                                  ],
                                  Expanded(
                                    child: Text(
                                      lastMessageText,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontSize: 14,
                                        height: 1.4,
                                        fontWeight: hasUnread ? FontWeight.w700 : FontWeight.w400,
                                        color: hasUnread ? scheme.onSurface.withValues(alpha: 0.9) : scheme.onSurface.withValues(alpha: 0.58),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                      ),
                    ),
                    _UnreadPill(count: chat.unreadCount),
                  ],
                ),

                const SizedBox(height: 6),

                // Ad title
                if (chat.adTitle.isNotEmpty)
                  Row(
                    children: [
                      Icon(Icons.sell_outlined, size: 13, color: scheme.onSurface.withValues(alpha: 0.4)),
                      const SizedBox(width: 5),
                      Flexible(
                        child: Text(
                          chat.adTitle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(fontSize: 12, color: scheme.onSurface.withValues(alpha: 0.45)),
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          ),

          const SizedBox(width: 14),

          // Ad cover
          _AdCover(path: chatImagePath(chat.adImageUrl)),
        ],
      ),
    );

    if (isSelectionMode) {
      return AppPressable(
        pressedScale: 0.985,
        onTap: () => ref.read(chatControllerProvider.notifier).toggleChatSelection(chat.id),
        onLongPress: () => ref.read(chatControllerProvider.notifier).toggleChatSelection(chat.id),
        child: content,
      );
    }

    // Swipe to delete when not selecting
    return Dismissible(
      key: ValueKey(chat.id),
      direction: DismissDirection.endToStart,
      background: _SwipeBackground(label: texts.delete),
      confirmDismiss: (direction) async {
        return await context.showAlertDialog(
              message: context.localization.areYouSureToDelete,
              dialogTypeEnum: DialogTypeEnum.warning,
              onCancel: () => context.pop(false),
              onOk: () {
                context.pop(true);
              },
            ) ??
            false;
      },
      onDismissed: (direction) {
        ref.read(chatControllerProvider.notifier).deleteSingleChat(
              chatId: chat.id,
              onFailure: (message, type) async {
                await context.showAlertDialog<void>(
                  message: message,
                  dialogTypeEnum: type,
                );
              },
              onSuccess: () {},
            );
      },
      child: AppPressable(
        pressedScale: 0.975,
        onTap: () async {
          await ref.read(chatControllerProvider.notifier).markChatAsReadLocally(
                chatId: chat.id,
              );
          if (!context.mounted) return;
          await context.chatToChatDetails(
            chat: chat,
          );

          // Refresh chat list after returning from chat details
          await ref.read(chatControllerProvider.notifier).fetchChats(
                onFailure: (_, __) async {},
              );
        },
        onLongPress: () {
          ref.read(chatControllerProvider.notifier).toggleSelectionMode();
          ref.read(chatControllerProvider.notifier).toggleChatSelection(chat.id);
        },
        child: content,
      ),
    );
  }

  static String _timeLabel(BuildContext context, DateTime time, String localeKey) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final day = DateTime(time.year, time.month, time.day);
    if (now.difference(time).inSeconds.abs() < 60) return ChatTexts.of(context).now;
    if (day == today) return DateFormat('h:mm a', localeKey).format(time);
    if (today.difference(day).inDays == 1) return context.localization.yesterday;
    if (today.difference(day).inDays < 7) return DateFormat('EEEE', localeKey).format(time);
    return DateFormat('d/M', localeKey).format(time);
  }
}

class _AdCover extends StatelessWidget {
  final String? path;

  const _AdCover({required this.path});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    const size = 54.0;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: scheme.onSurface.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: scheme.onSurface.withValues(alpha: 0.07)),
      ),
      clipBehavior: Clip.antiAlias,
      child: path == null
          ? Icon(Icons.sell_outlined, color: scheme.onSurface.withValues(alpha: 0.35), size: 22)
          : AppImageWidget(
              path: path,
              width: size,
              height: size,
              fit: BoxFit.cover,
              radius: 0,
              isPadding: false,
              disablePreview: true,
            ),
    );
  }
}

/// Unread count as a soft pill that pops in and out.
class _UnreadPill extends StatelessWidget {
  final int count;

  const _UnreadPill({required this.count});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return AnimatedSwitcher(
      duration: AppMotion.medium,
      switchInCurve: AppMotion.softBack,
      switchOutCurve: AppMotion.emphasizedAccelerate,
      transitionBuilder: (child, animation) => ScaleTransition(
        scale: animation,
        child: FadeTransition(opacity: animation, child: child),
      ),
      child: count <= 0
          ? const SizedBox.shrink(key: ValueKey(0))
          : Container(
              key: ValueKey(count),
              margin: const EdgeInsetsDirectional.only(start: 8),
              constraints: const BoxConstraints(minWidth: 22),
              padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
              decoration: BoxDecoration(
                color: scheme.primary.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(20),
              ),
              alignment: Alignment.center,
              child: Text(
                count > 99 ? '99+' : '$count',
                style: TextStyle(fontSize: 12, height: 1.35, fontWeight: FontWeight.w800, color: scheme.primary),
              ),
            ),
    );
  }
}

class _SelectionCheck extends StatelessWidget {
  final bool selected;

  const _SelectionCheck({required this.selected});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return AnimatedContainer(
      duration: AppMotion.medium,
      curve: AppMotion.emphasized,
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: selected ? scheme.primary : Colors.transparent,
        border: Border.all(color: selected ? scheme.primary : scheme.onSurface.withValues(alpha: 0.25), width: 1.6),
      ),
      child: AnimatedScale(
        duration: AppMotion.medium,
        curve: AppMotion.softBack,
        scale: selected ? 1 : 0,
        child: Icon(Icons.check_rounded, size: 16, color: scheme.onPrimary),
      ),
    );
  }
}

class _SwipeBackground extends StatelessWidget {
  final String label;

  const _SwipeBackground({required this.label});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4),
      decoration: BoxDecoration(
        color: scheme.error.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(22),
      ),
      alignment: AlignmentDirectional.centerEnd,
      padding: const EdgeInsetsDirectional.only(end: 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.delete_outline_rounded, color: scheme.error, size: 24),
          const SizedBox(height: 2),
          Text(label, style: TextStyle(color: scheme.error, fontSize: 12, fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}
