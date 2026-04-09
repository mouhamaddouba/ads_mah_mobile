import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_back_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/ads_search_controller_provider.dart';

class AdsSearchAppBarView extends HookConsumerWidget {
  const AdsSearchAppBarView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final selectedTitleFilter = ref.watch(
      adsSearchControllerProvider.select(
        (value) => value.adsFilterData.selectedTitleFilter,
      ),
    );

    final textEditingController = useTextEditingController(
      text: selectedTitleFilter ?? '',
    );

    useEffect(
      () {
        if (selectedTitleFilter != textEditingController.text) {
          textEditingController.text = selectedTitleFilter ?? '';
        }
        return null;
      },
      [selectedTitleFilter],
    );

    final isTextEmpty = useListenableSelector(
      textEditingController,
      () => textEditingController.text.isEmpty,
    );

    return Row(
      children: [
        // Back
        const AppBackWidget(),

        // Space
        const Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Search Input
        Expanded(
          child: AppTextFieldWidget(
            hintText: context.localization.theSearch,
            textController: textEditingController,
            textInputAction: TextInputAction.search,
            maxLines: 1,
            prefixIconData: Icons.search,
            suffixIconData: isTextEmpty ? null : Icons.clear,
            onSuffixIconTap: () {
              textEditingController.clear();
              final controller = ref.read(
                adsSearchControllerProvider.notifier,
              );
              controller.updateAdsFilterData(
                data: controller.state.adsFilterData.copyWith(
                  selectedTitleFilter: '',
                ),
              );
              controller.getAllFilteredAds(
                onSuccess: (String message) async {},
                onFailure: (String message, DialogTypeEnum dialogTypeEnum) async {},
              );
            },
            onFieldSubmitted: (String text) {
              final controller = ref.read(
                adsSearchControllerProvider.notifier,
              );
              controller.updateAdsFilterData(
                data: controller.state.adsFilterData.copyWith(
                  selectedTitleFilter: text.isEmpty ? '' : text,
                ),
              );
              controller.getAllFilteredAds(
                onSuccess: (String message) async {},
                onFailure: (String message, DialogTypeEnum dialogTypeEnum) async {},
              );
            },
          ),
        ),
      ],
    );
  }
}
