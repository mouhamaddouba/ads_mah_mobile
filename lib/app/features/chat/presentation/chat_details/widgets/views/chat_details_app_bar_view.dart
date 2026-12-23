import 'package:ads_mah_mobile/app/core/motion/app_motion.dart';
import 'package:ads_mah_mobile/app/core/motion/app_pressable.dart';
import 'package:ads_mah_mobile/app/features/chat/presentation/widgets/chat_image_path.dart';
import 'package:ads_mah_mobile/app/features/chat/presentation/widgets/chat_typing_dots_widget.dart';
import 'package:ads_mah_mobile/app/features/users/presentation/users_info/widgets/user_initials_avatar_widget.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/features/complaints/core/values/enums/complaint_target_type_enum.dart';
import 'package:ads_mah_mobile/app/features/complaints/presentation/complaints_view.dart';
import 'package:ads_mah_mobile/app/features/users/presentation/extensions/user_info_extensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_back_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:ads_mah_mobile/app/routing/app_router_routes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../chat/providers/chat_controller_provider.dart';
import '../../providers/chat_details_controller_provider.dart';

/// App bar for the chat details screen showing other party info.
class ChatDetailsAppBarView extends ConsumerWidget implements PreferredSizeWidget {
  final int chatId;

  const ChatDetailsAppBarView({
    super.key,
    required this.chatId,
  });

  @override
  Size get preferredSize => const Size.fromHeight(
        kToolbarHeight,
      );

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final chat = ref.watch(
      chatDetailsControllerProvider.select(
        (
          value,
        ) =>
            value.chat,
      ),
    );

    final currentUserId = ref.watch(
      chatDetailsControllerProvider.select(
        (
          value,
        ) =>
            value.currentUserId,
      ),
    );

    final isOtherPartyTyping = ref.watch(
      chatDetailsControllerProvider.select(
        (
          value,
        ) =>
            value.isOtherPartyTyping,
      ),
    );

    final isBlocked = ref.watch(
      chatDetailsControllerProvider.select(
        (
          value,
        ) =>
            value.isBlocked,
      ),
    );

    final isOtherPartyOnline = ref.watch(
      chatDetailsControllerProvider.select(
        (
          value,
        ) =>
            value.isEffectiveOnline,
      ),
    );

    final otherPartyLastSeenAt = ref.watch(
      chatDetailsControllerProvider.select(
        (
          value,
        ) =>
            value.otherPartyLastSeenAt,
      ),
    );

    // Forces rebuild to update "time ago" texts
    ref.watch(
      chatDetailsControllerProvider.select(
        (
          value,
        ) =>
            value.lastStatusUpdateAt,
      ),
    );

    final otherParty = chat?.getOtherParty(
      currentUserId,
    );
    final scheme = context.theme.colorScheme;
    final name = otherParty == null ? '' : (otherParty.fullName.isNotEmpty ? otherParty.fullName : otherParty.username);

    // One status at a time, swapped with a soft vertical slide
    final String statusKey;
    final Widget status;
    if (isBlocked || otherParty == null) {
      statusKey = 'none';
      status = const SizedBox.shrink();
    } else if (isOtherPartyTyping) {
      statusKey = 'typing';
      status = Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          ChatTypingDotsWidget(color: scheme.primary, dotSize: 4.5, spacing: 2.5),
          const SizedBox(width: 6),
          Text(context.localization.typing, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: scheme.primary)),
        ],
      );
    } else if (isOtherPartyOnline) {
      statusKey = 'online';
      status = Text(
        context.localization.online,
        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Color(0xFF3DBE7A)),
      );
    } else if (otherPartyLastSeenAt != null) {
      statusKey = 'seen';
      status = Text(
        '${context.localization.lastSeenSince} ${otherParty.toUserInfo().lastSeenSince(ref: ref)}',
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(fontSize: 12, color: scheme.onSurface.withValues(alpha: 0.5)),
      );
    } else {
      statusKey = 'none';
      status = const SizedBox.shrink();
    }

    return Row(
      children: [
        // Back
        const AppBackWidget(),

        const SizedBox(width: 6),

        // Who
        Expanded(
          child: AppPressable(
            pressedScale: 0.98,
            onTap: () {
              if (otherParty != null) {
                context.pushNamed(
                  AppRouterEnum.userDetails.name,
                  pathParameters: {
                    'userId': otherParty.id.toString(),
                  },
                );
              }
            },
            child: Row(
              children: [
                if (otherParty != null)
                  _PresenceAvatar(
                    name: name,
                    pictureUri: chatImagePath(otherParty.profilePictureUri),
                    online: isOtherPartyOnline && !isBlocked,
                  ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 17, height: 1.3, fontWeight: FontWeight.w800, color: scheme.onSurface),
                      ),
                      AnimatedSize(
                        duration: AppMotion.medium,
                        curve: AppMotion.emphasized,
                        alignment: AlignmentDirectional.topStart,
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
                              position: Tween(begin: const Offset(0, 0.6), end: Offset.zero).animate(animation),
                              child: child,
                            ),
                          ),
                          child: KeyedSubtree(key: ValueKey(statusKey), child: status),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),

        // Menu
        PopupMenuButton<String>(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
          color: scheme.surface,
          elevation: 6,
          icon: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: scheme.onSurface.withValues(alpha: 0.05),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.more_horiz_rounded,
              color: scheme.onSurface,
            ),
          ),
          onSelected: (
            value,
          ) async {
            final controller = ref.read(
              chatDetailsControllerProvider.notifier,
            );

            if (value == 'delete') {
              final chatController = ref.read(
                chatControllerProvider.notifier,
              );
              final chatId = ref
                  .read(
                    chatDetailsControllerProvider,
                  )
                  .chat
                  ?.id;

              if (chatId == null) return;

              await context.showAlertDialog<void>(
                title: context.localization.deleteChat,
                message: context.localization.areYouSureToDelete,
                dialogTypeEnum: DialogTypeEnum.warning,
                textOk: context.localization.ok,
                textCancel: context.localization.cancel,
                onOk: () async {
                  await chatController.deleteSingleChat(
                    chatId: chatId,
                    onFailure: (message, dialogType) async {
                      await context.showAlertDialog<void>(
                        message: message,
                        dialogTypeEnum: dialogType
                      );
                    },
                    onSuccess: () {
                      context.showToast(context.localization.chatDeletedSuccessfully);
                      context.pop(); // Go back to chat list
                    },
                  );
                },
                onCancel: () => context.pop(),
              );
            } else if (value == 'block') {
              await controller.blockUser(
                onFailure: (message, dialogType) async {
                  await context.showAlertDialog<void>(
                    message: message,
                    dialogTypeEnum: dialogType
                  );
                },
                onSuccess: () {
                  context.showToast(context.localization.userBlockedSuccessfully);
                },
              );
            } else if (value == 'unblock') {
              await controller.unblockUser(
                onFailure: (message, dialogType) async {
                  await context.showAlertDialog<void>(
                    message: message,
                    dialogTypeEnum: dialogType
                  );
                },
                onSuccess: () {
                  context.showToast(context.localization.userUnblockedSuccessfully);
                },
              );
            } else if (value == 'report') {
              final state = ref.read(chatDetailsControllerProvider);
              final otherParty = state.chat?.getOtherParty(state.currentUserId);

              if (otherParty != null) {
                await context.showAlertDialog<void>(
                  dialogTypeEnum: DialogTypeEnum.neutral,
                  onClose: () {},
                  content: ComplaintsView(
                    target: ComplaintTargetTypeEnum.user,
                    complaintAboutUserIdValue: otherParty.id,
                  ),
                );
              }
            }
          },
          itemBuilder: (
            context,
          ) {
            final isBlockedByMe = ref
                .read(
                  chatDetailsControllerProvider,
                )
                .isBlockedByMe;

            return [
              PopupMenuItem(
                value: isBlockedByMe ? 'unblock' : 'block',
                child: AppTextWidget(
                  isBlockedByMe ? context.localization.unblockUser : context.localization.blockUser,
                ),
              ),
              PopupMenuItem(
                value: 'report',
                child: AppTextWidget(
                  context.localization.reportUser,
                ),
              ),
              PopupMenuItem(
                value: 'delete',
                child: AppTextWidget(
                  context.localization.deleteChat,
                  textColor: AppColors.red01,
                ),
              ),
            ];
          },
        ),
      ],
    );
  }
}

/// Avatar with a presence dot that breathes a soft halo while the person is online.
class _PresenceAvatar extends StatefulWidget {
  final String name;
  final String? pictureUri;
  final bool online;

  const _PresenceAvatar({required this.name, required this.pictureUri, required this.online});

  @override
  State<_PresenceAvatar> createState() => _PresenceAvatarState();
}

class _PresenceAvatarState extends State<_PresenceAvatar> with SingleTickerProviderStateMixin {
  late final AnimationController _halo = AnimationController(vsync: this, duration: const Duration(milliseconds: 1800));

  @override
  void initState() {
    super.initState();
    if (widget.online) _halo.repeat();
  }

  @override
  void didUpdateWidget(covariant _PresenceAvatar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.online && !_halo.isAnimating) _halo.repeat();
    if (!widget.online) _halo.stop();
  }

  @override
  void dispose() {
    _halo.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    const green = Color(0xFF3DBE7A);
    return SizedBox(
      width: 46,
      height: 46,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          UserInitialsAvatarWidget(name: widget.name, pictureUri: widget.pictureUri, size: 46),
          PositionedDirectional(
            bottom: -1,
            end: -1,
            child: AnimatedScale(
              duration: AppMotion.medium,
              curve: AppMotion.softBack,
              scale: widget.online ? 1 : 0,
              child: SizedBox(
                width: 15,
                height: 15,
                child: AnimatedBuilder(
                  animation: _halo,
                  builder: (context, _) {
                    final t = Curves.easeOut.transform(_halo.value);
                    return Stack(
                      clipBehavior: Clip.none,
                      alignment: Alignment.center,
                      children: [
                        Transform.scale(
                          scale: 1 + t * 1.1,
                          child: Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: green.withValues(alpha: 0.35 * (1 - t)),
                            ),
                          ),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            color: green,
                            shape: BoxShape.circle,
                            border: Border.all(color: scheme.surface, width: 2.5),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
