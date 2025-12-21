import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/ads/core/values/enums/publish_ad/publish_ad_mode_enum.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/publish_ad/providers/publish_ad_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_back_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class PublishAdAppBarView extends ConsumerWidget {
  const PublishAdAppBarView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isLoading = ref.watch(
      publishAdControllerProvider.select(
        (value) => value.isLoading,
      ),
    );

    final mode = ref.watch(
      publishAdControllerProvider.select(
        (value) => value.mode,
      ),
    );

    return Row(
      children: [
        // Back
        AppBackWidget(
          onTap: () async {
            final controller = ref.read(
              publishAdControllerProvider.notifier,
            );
            await controller.saveAsDraftPop(
              context: context,
            );
          },
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Title
        Expanded(
          child: AppTextWidget(
            isLoading
                ? ''
                : switch (mode) {
                    PublishAdModeEnum.create => context.localization.publishAd,
                    PublishAdModeEnum.edit => context.localization.editAd,
                    PublishAdModeEnum.draftFinish => context.localization.finishAd,
                  },
            textAlign: TextAlign.start,
            // fontSize: context.theme.textTheme.headlineSmall!.fontSize!,
            fontSize: AppDimensions.fontSize24,
            // textColor: context.theme.textTheme.headlineSmall!.color,
            // fontWeight: context.theme.textTheme.headlineSmall!.fontWeight!,
            fontWeight: FontWeight.w400,
            maxLines: 1,
          ),
        ),

        // const ProfileEditView(),
      ],
    );
  }
}