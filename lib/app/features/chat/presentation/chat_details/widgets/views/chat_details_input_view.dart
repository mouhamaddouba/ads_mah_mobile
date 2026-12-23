import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/motion/app_motion.dart';
import 'package:ads_mah_mobile/app/core/motion/app_pressable.dart';
import 'package:ads_mah_mobile/app/features/generic/file_picker_sheet/file_picker_sheet_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../providers/chat_details_controller_provider.dart';

/// The composer: one soft pill holding the attach button, the text and a send button that
/// morphs in as soon as there is something to send.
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
    useListenable(textController);
    useListenable(focusNode);

    final scheme = context.theme.colorScheme;
    final canRequestReview = ref.watch(chatDetailsControllerProvider.select((v) => v.canRequestReview));
    final hasReviewPending = ref.watch(chatDetailsControllerProvider.select((v) => v.hasReviewPending));
    final isRequestingReview = ref.watch(chatDetailsControllerProvider.select((v) => v.isRequestingReview));
    final showReviewSection = ref.watch(chatDetailsControllerProvider.select((v) => v.showReviewSection));
    final isBlockedByMe = ref.watch(chatDetailsControllerProvider.select((v) => v.isBlockedByMe));
    final isBlockedByOther = ref.watch(chatDetailsControllerProvider.select((v) => v.isBlockedByOther));
    final isBlocked = isBlockedByMe || isBlockedByOther;

    final hasText = textController.text.trim().isNotEmpty;
    final focused = focusNode.hasFocus;

    if (isBlocked) {
      return Container(
        margin: const EdgeInsets.fromLTRB(16, 4, 16, 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: scheme.onSurface.withValues(alpha: 0.04),
          borderRadius: BorderRadius.circular(22),
        ),
        child: Row(
          children: [
            Icon(Icons.block_rounded, color: scheme.onSurface.withValues(alpha: 0.45), size: 28),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    (isBlockedByMe && isBlockedByOther)
                        ? context.localization.mutualBlock
                        : isBlockedByMe
                            ? context.localization.youBlockedUser
                            : context.localization.userBlockedYou,
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: scheme.onSurface),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    context.localization.cannotSendMessages,
                    style: TextStyle(fontSize: 13, color: scheme.onSurface.withValues(alpha: 0.55)),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 4, 12, 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // The pill
          Expanded(
            child: AnimatedContainer(
              duration: AppMotion.medium,
              curve: AppMotion.emphasized,
              padding: const EdgeInsets.all(5),
              decoration: BoxDecoration(
                color: scheme.surface,
                borderRadius: BorderRadius.circular(26),
                border: Border.all(
                  color: focused ? scheme.primary.withValues(alpha: 0.45) : scheme.onSurface.withValues(alpha: 0.09),
                  width: focused ? 1.4 : 1,
                ),
                boxShadow: [
                  BoxShadow(
                    color: (focused ? scheme.primary : Colors.black).withValues(alpha: focused ? 0.10 : 0.05),
                    blurRadius: focused ? 18 : 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  // Attach
                  _RoundButton(
                    icon: Icons.add_rounded,
                    background: scheme.onSurface.withValues(alpha: 0.06),
                    color: scheme.onSurface.withValues(alpha: 0.75),
                    onTap: () => _showAttachmentOptions(context, ref),
                  ),

                  // Text
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: TextField(
                        controller: textController,
                        focusNode: focusNode,
                        minLines: 1,
                        maxLines: 5,
                        textInputAction: TextInputAction.send,
                        textCapitalization: TextCapitalization.sentences,
                        cursorColor: scheme.primary,
                        style: TextStyle(fontSize: 15, height: 1.4, color: scheme.onSurface),
                        onChanged: (text) => ref.read(chatDetailsControllerProvider.notifier).onTextChanged(text),
                        onSubmitted: (_) => _send(context, ref, textController, focusNode),
                        decoration: InputDecoration(
                          isDense: true,
                          filled: false,
                          border: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          contentPadding: const EdgeInsets.symmetric(vertical: 10),
                          hintText: context.localization.writeYourMessage,
                          hintStyle: TextStyle(fontSize: 15, color: scheme.onSurface.withValues(alpha: 0.38)),
                        ),
                      ),
                    ),
                  ),

                  // Send, morphing in
                  AnimatedSize(
                    duration: AppMotion.medium,
                    curve: AppMotion.emphasized,
                    child: AnimatedSwitcher(
                      duration: AppMotion.medium,
                      switchInCurve: AppMotion.softBack,
                      switchOutCurve: AppMotion.emphasizedAccelerate,
                      transitionBuilder: (child, animation) => ScaleTransition(
                        scale: animation,
                        child: RotationTransition(
                          turns: Tween(begin: -0.18, end: 0.0).animate(animation),
                          child: FadeTransition(opacity: animation, child: child),
                        ),
                      ),
                      child: hasText
                          ? _RoundButton(
                              key: const ValueKey('send'),
                              icon: Icons.arrow_upward_rounded,
                              background: scheme.primary,
                              color: scheme.onPrimary,
                              onTap: () => _send(context, ref, textController, focusNode),
                            )
                          : const SizedBox(key: ValueKey('idle'), width: 0, height: 40),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Review star
          if (canRequestReview || hasReviewPending) ...[
            const SizedBox(width: 8),
            Padding(
              padding: const EdgeInsets.only(bottom: 3),
              child: isRequestingReview
                  ? SizedBox(
                      width: 44,
                      height: 44,
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: CircularProgressIndicator(strokeWidth: 2, color: scheme.tertiary),
                      ),
                    )
                  : _RoundButton(
                      size: 44,
                      icon: hasReviewPending ? (showReviewSection ? Icons.star_rounded : Icons.star_outline_rounded) : Icons.star_border_rounded,
                      background: scheme.tertiary.withValues(alpha: 0.14),
                      color: scheme.tertiary,
                      onTap: () {
                        if (hasReviewPending) {
                          ref.read(chatDetailsControllerProvider.notifier).toggleReviewSection();
                        } else {
                          _requestReview(context, ref);
                        }
                      },
                    ),
            ),
          ],
        ],
      ),
    );
  }

  void _requestReview(
    BuildContext context,
    WidgetRef ref,
  ) {
    ref.read(chatDetailsControllerProvider.notifier).requestReview(
          onFailure: (message, dialogType) async {
            await context.showAlertDialog<void>(
              message: message,
              dialogTypeEnum: dialogType,
            );
          },
          onSuccess: () {
            context.showToast(
              context.localization.reviewRequestSent,
            );
          },
        );
  }

  void _send(
    BuildContext context,
    WidgetRef ref,
    TextEditingController textController,
    FocusNode focusNode,
  ) {
    final text = textController.text.trim();
    if (text.isEmpty) return;

    HapticFeedback.lightImpact();
    ref.read(chatDetailsControllerProvider.notifier).sendTextMessage(
          content: text,
          onFailure: (message, dialogType) async {
            await context.showAlertDialog<void>(
              message: message,
              dialogTypeEnum: dialogType,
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
    await context.showAppModalBottomSheet<void>(
      isScrollControlled: false,
      widget: FilePickerSheetView(
        withCropping: false,
        onFilesSelected: (List<XFile> files) async {
          if (files.isEmpty) return;
          // Only the first file is sent
          await ref.read(chatDetailsControllerProvider.notifier).sendImageMessage(
                imagePath: files.first.path,
                onFailure: (message, dialogType) async {
                  await context.showAlertDialog<void>(
                    message: message,
                    dialogTypeEnum: dialogType,
                  );
                },
              );
        },
      ),
    );
  }
}

class _RoundButton extends StatelessWidget {
  final IconData icon;
  final Color background;
  final Color color;
  final VoidCallback onTap;
  final double size;

  const _RoundButton({
    super.key,
    required this.icon,
    required this.background,
    required this.color,
    required this.onTap,
    this.size = 40,
  });

  @override
  Widget build(BuildContext context) {
    return AppPressable(
      pressedScale: 0.88,
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(color: background, shape: BoxShape.circle),
        child: Icon(icon, color: color, size: size * 0.55),
      ),
    );
  }
}
