import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/auth/core/values/enums/auth_register_step_enum.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/values/enums/ad_type_enum.dart';
import '../../../../core/values/enums/publish_ad/publish_ad_step_enum.dart';
import '../../providers/publish_ad_controller_provider.dart';

class PublishAdStepTitleAndOrderView extends ConsumerWidget {
  const PublishAdStepTitleAndOrderView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final publishAdStep = ref.watch(
      publishAdControllerProvider.select(
        (value) => value.step,
      ),
    );

    final isSupplyAd = ref.watch(
      publishAdControllerProvider.select(
        (value) => value.ad.type == AdTypeEnum.supply,
      ),
    );

    return Row(
      children: [
        // Title
        Expanded(
          child: AppTextWidget(
            switch (publishAdStep) {
              PublishAdStepEnum.step01 => context.localization.gettingStarted,
              PublishAdStepEnum.step02 => context.localization.tellUsMore,
              PublishAdStepEnum.step03 => context.localization.addImages,
              PublishAdStepEnum.step04 => isSupplyAd ? context.localization.setYourPrice : context.localization.nameYourPrice,
              PublishAdStepEnum.step05 => context.localization.describeYourAdAccurately,
            },
            textColor: context.theme.textTheme.titleMedium!.color,
            fontSize: AppDimensions.fontSize24,
            fontWeight: FontWeight.w600,
          ),
        ),

        const Gap(
          AppDimensions.marginOrPadding24,
        ),

        // Step order
        AppTextWidget(
          '${context.localization.step} ${publishAdStep.order} / ${AuthRegisterStepEnum.values.length}',
          textColor: context.theme.colorScheme.onSurface,
          fontSize: AppDimensions.fontSize14,
          fontWeight: FontWeight.w600,
        ),
      ],
    );
  }
}