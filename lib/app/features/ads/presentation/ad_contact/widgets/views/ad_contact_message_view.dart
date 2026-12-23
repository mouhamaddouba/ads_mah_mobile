import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/motion/app_motion.dart';
import 'package:ads_mah_mobile/app/core/motion/app_orbit_loader.dart';
import 'package:ads_mah_mobile/app/core/motion/app_pressable.dart';
import 'package:ads_mah_mobile/app/core/motion/app_settle_in.dart';
import 'package:ads_mah_mobile/app/features/chat/domain/entities/chat.dart';
import 'package:ads_mah_mobile/app/features/chat/presentation/chat/routing/chat_routing.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../domain/entities/ad.dart';
import '../../../ad_details/values/ad_details_texts.dart';
import '../../providers/ad_contact_controller_provider.dart';

/// The first message: a few one-tap openers, the text, and a send pill that wakes up as soon as
/// there is something to send.
class AdContactMessageView extends ConsumerWidget {
  final Ad ad;

  const AdContactMessageView({
    super.key,
    required this.ad,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final scheme = Theme.of(context).colorScheme;
    final texts = AdDetailsTexts.of(context);
    final state = ref.watch(
      adContactControllerProvider(
        ad,
      ),
    );

    final controller = ref.read(
      adContactControllerProvider(
        ad,
      ).notifier,
    );

    final canSend = !state.isSending && state.message.trim().isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Title
        Text(
          '${context.localization.send} ${context.localization.message} ${context.localization.mWith} ${ad.user?.username ?? ''}',
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: scheme.onSurface, height: 1.4),
        ),
        const SizedBox(height: 12),

        // Openers
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (var i = 0; i < texts.quickReplies.length; i++)
              AppSettleIn(
                index: i + 2,
                offsetY: 10,
                child: _QuickReplyChip(
                  label: texts.quickReplies[i],
                  selected: state.message.trim() == texts.quickReplies[i],
                  onTap: () => controller.onMessageChanged(texts.quickReplies[i]),
                ),
              ),
          ],
        ),
        const SizedBox(height: 14),

        // Field
        Container(
          padding: const EdgeInsets.fromLTRB(4, 4, 4, 0),
          decoration: BoxDecoration(
            color: scheme.surface,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: scheme.onSurface.withValues(alpha: 0.07)),
          ),
          child: AppTextFieldWidget(
            text: state.message,
            minLines: 6,
            maxLines: 6,
            maxLength: 1000,
            onChanged: (
              String value,
            ) {
              controller.onMessageChanged(
                value,
              );
            },
          ),
        ),
        const SizedBox(height: 18),

        // Send
        AppPressable(
          onTap: !canSend
              ? null
              : () {
                  controller.onSendPressed(
                    onSuccess: (
                      Chat chat,
                    ) {
                      context.pop(); // Go back from contact page

                      context.chatToChatDetails(
                        chat: chat,
                      );
                    },
                    onFailure: (
                      String message,
                    ) {
                      context.showAlertDialog<void>(
                        message: message,
                        dialogTypeEnum: DialogTypeEnum.error,
                      );
                    },
                  );
                },
          child: AnimatedContainer(
            duration: AppMotion.medium,
            curve: AppMotion.emphasized,
            height: 54,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(27),
              color: canSend || state.isSending ? scheme.primary : scheme.onSurface.withValues(alpha: 0.08),
              boxShadow: canSend
                  ? [BoxShadow(color: scheme.primary.withValues(alpha: 0.30), blurRadius: 18, offset: const Offset(0, 8))]
                  : const [],
            ),
            alignment: Alignment.center,
            child: AnimatedSwitcher(
              duration: AppMotion.quick,
              child: state.isSending
                  ? AppOrbitLoader(key: const ValueKey('sending'), size: 28, color: scheme.onPrimary)
                  : Row(
                      key: const ValueKey('send'),
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          context.localization.send,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: canSend ? scheme.onPrimary : scheme.onSurface.withValues(alpha: 0.4),
                          ),
                        ),
                        const SizedBox(width: 8),
                        AnimatedRotation(
                          turns: canSend ? 0 : -0.08,
                          duration: AppMotion.medium,
                          curve: AppMotion.softBack,
                          child: Icon(
                            Icons.send_rounded,
                            size: 18,
                            color: canSend ? scheme.onPrimary : scheme.onSurface.withValues(alpha: 0.4),
                            textDirection: Directionality.of(context),
                          ),
                        ),
                      ],
                    ),
            ),
          ),
        ),
      ],
    );
  }
}

class _QuickReplyChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _QuickReplyChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return AppPressable(
      onTap: onTap,
      child: AnimatedContainer(
        duration: AppMotion.medium,
        curve: AppMotion.emphasized,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? scheme.primary.withValues(alpha: 0.12) : scheme.surface,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: selected ? scheme.primary.withValues(alpha: 0.4) : scheme.onSurface.withValues(alpha: 0.10)),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: selected ? scheme.primary : scheme.onSurface.withValues(alpha: 0.75),
          ),
        ),
      ),
    );
  }
}
