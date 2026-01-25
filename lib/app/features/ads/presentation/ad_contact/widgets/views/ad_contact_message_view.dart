import 'package:ads_mah_mobile/app/core/extensions/colors_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ads_mah_mobile/app/features/chat/presentation/chat/routing/chat_routing.dart';
import 'package:ads_mah_mobile/app/features/chat/domain/entities/chat.dart';

import '../../../../domain/entities/ad.dart';
import '../../providers/ad_contact_controller_provider.dart';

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

    return AppContainerWidget(
      padding: const EdgeInsets.all(
        AppDimensions.marginOrPadding16,
      ),
      color: context.theme.colorScheme.surface,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title
          AppTextWidget(
            '${context.localization.send} '
            '${context.localization.message} '
            '${context.localization.mWith} '
            '${ad.user?.username ?? ''}',
            fontSize: AppDimensions.fontSize20,
            fontWeight: FontWeight.bold,
            textAlign: TextAlign.center,
          ),

          const Gap(
            AppDimensions.marginOrPadding16,
          ),

          // Label
          AppTextWidget(
            '${context.localization.message} *',
            fontSize: AppDimensions.fontSize14,
            textAlign: TextAlign.start,
          ),

          const Gap(
            AppDimensions.marginOrPadding08,
          ),

          // Field
          AppTextFieldWidget(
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

          // const Gap(
          //   AppDimensions.marginOrPadding04,
          // ),

          // Counter
          // AppTextWidget(
          //   '1000 / ${state.message.length}',
          //   fontSize: AppDimensions.fontSize12,
          //   textColor: context.theme.colorScheme.onSurfaceVariant,
          //   textAlign: TextAlign.end,
          // ),
          const Gap(
            AppDimensions.marginOrPadding24,
          ),

          // Send Button
          AppButtonWidget(
            text: state.isSending ? '' : context.localization.send,
            icon: state.isSending
                ? SizedBox(
                    width: AppDimensions.iconSize24,
                    height: AppDimensions.iconSize24,
                    child: CircularProgressIndicator(
                      color: context.theme.colorScheme.onPrimary,
                      strokeWidth: 2,
                    ),
                  )
                : null,
            disabled: state.isSending || state.message.trim().isEmpty,
            onPressed: () {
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
                  context.showAlertDialog(
                    message: message,
                    dialogTypeEnum: DialogTypeEnum.error,
                    onOk: () {
                      context.pop();
                    },
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }
}
