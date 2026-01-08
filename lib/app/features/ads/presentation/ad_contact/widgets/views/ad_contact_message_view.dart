import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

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

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Title
        AppTextWidget(
          '${context.localization.send} '
          '${context.localization.message} '
          '${context.localization.mWith} '
          '${ad.user?.username ?? ''}',
          fontSize: AppDimensions.fontSize18,
          fontWeight: FontWeight.bold,
        ),

        const Gap(
          AppDimensions.marginOrPadding08,
        ),

        // Label
        AppTextWidget(
          '${context.localization.message} *',
          fontSize: AppDimensions.fontSize14,
        ),

        const Gap(
          AppDimensions.marginOrPadding08,
        ),

        // Field
        AppTextFieldWidget(
          text: state.message,
          maxLines: 5,
          onChanged:
              (
                value,
              ) {
                controller.onMessageChanged(
                  value,
                );
              },
        ),

        const Gap(
          AppDimensions.marginOrPadding04,
        ),

        // Counter
        Align(
          alignment: AlignmentDirectional.centerEnd,
          child: AppTextWidget(
            '${state.message.length} / 1000',
            fontSize: AppDimensions.fontSize12,
            textColor: context.theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
