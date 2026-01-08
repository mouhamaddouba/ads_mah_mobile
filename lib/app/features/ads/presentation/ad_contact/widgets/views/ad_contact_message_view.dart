import 'package:ads_mah_mobile/app/core/extensions/colors_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ads_mah_mobile/app/routing/app_router_routes.dart';
import 'package:ads_mah_mobile/app/routing/app_router_keys.dart';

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

    return Container(
      padding: const EdgeInsets.all(
        AppDimensions.marginOrPadding16,
      ),
      decoration: BoxDecoration(
        color: context.theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(
          AppDimensions.radius12,
        ),
        boxShadow: [
          BoxShadow(
            color: context.theme.colorScheme.onSurfaceVariant.applyOpacity(
              value: AppConstants.opacity_01,
            ),
            blurRadius: AppDimensions.radius10,
            offset: const Offset(
              AppDimensions.zero,
              AppDimensions.marginOrPadding04,
            ),
          ),
        ],
      ),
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
            onChanged:
                (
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
            text: state.isSending ? context.localization.pleaseWait : context.localization.send,
            disabled: state.isSending || state.message.trim().isEmpty,
            onPressed: () {
              controller.onSendPressed(
                onSuccess:
                    ({
                      int? chatId,
                    }) {
                      context.showAlertDialog(
                        message: context.localization.operationIsDone,
                        dialogTypeEnum: DialogTypeEnum.success,
                        onOk: () {
                          context.pop(); // Close dialog
                          context.pop(); // Go back from contact page

                          if (chatId != null) {
                            context.pushNamed(
                              AppRouterEnum.chatDetails.name,
                              pathParameters: {
                                AppRouterKeys.chatId: chatId.toString(),
                              },
                            );
                          } else {
                            context.pushNamed(
                              AppRouterEnum.chat.name,
                            );
                          }
                        },
                      );
                    },
                onFailure:
                    (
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
