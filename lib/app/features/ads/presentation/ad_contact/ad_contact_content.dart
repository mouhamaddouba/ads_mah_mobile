import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../domain/entities/ad.dart';
import 'providers/ad_contact_controller_provider.dart';
import 'widgets/views/ad_contact_message_view.dart';
import 'widgets/views/ad_contact_seller_view.dart';

class AdContactContent extends ConsumerWidget {
  final Ad ad;

  const AdContactContent({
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

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Spacing
        const Gap(
          AppDimensions.marginOrPadding16,
        ),

        // Seller Card
        AdContactSellerView(
          ad: ad,
        ),

        // Spacing
        const Gap(
          AppDimensions.marginOrPadding24,
        ),

        // Message Area
        AdContactMessageView(
          ad: ad,
        ),

        // Spacing
        const Gap(
          AppDimensions.marginOrPadding16,
        ),

        // Spacer
        const Spacer(),

        // Send Button
        AppButtonWidget(
          text: state.isSending ? context.localization.pleaseWait : context.localization.send,
          isGradient: true,
          disabled: state.isSending || state.message.trim().isEmpty,
          onPressed: () {
            controller.onSendPressed(
              onSuccess: () {
                context.showAlertDialog(
                  message: context.localization.operationIsDone,
                  dialogTypeEnum: DialogTypeEnum.success,
                  onOk: () {
                    context.pop(); // Close dialog
                    context.pop(); // Go back from contact page
                  },
                );
              },
              onFailure:
                  (
                    message,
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

        // Bottom Spacing
        const Gap(
          AppDimensions.marginOrPadding16,
        ),
      ],
    );
  }
}
