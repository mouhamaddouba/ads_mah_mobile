import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/utils/app_function_utils.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../hooks/user_info_details_published_ads_search_hook.dart';
import '../../providers/ads_controller_provider.dart';

class AdsSearchInputView extends HookConsumerWidget {
  const AdsSearchInputView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final searchText = ref.watch(
      adsControllerProvider.select(
        (value) => value.searchText,
      ),
    );

    final searchTextEditingController = useAdsSearch(
      ref: ref,
      initialText: searchText,
    );

    useEffect(
      () {
        AppFunctionUtils.delay(
          callback: () {
            if (searchText != searchTextEditingController.text) {
              searchTextEditingController.text = searchText;
            }
          },
        );

        return;
      },
      [
        searchText,
      ],
    );

    return AppTextFieldWidget(
      hintText: context.localization.whatAreYouLookingFor,
      textController: searchTextEditingController,
      maxLines: 1,
      textInputAction: TextInputAction.search,
      // onFieldSubmitted: (
      //   String text,
      // ) {
      //   // final controller = ref.read(
      //   //   homeControllerProvider.notifier,
      //   // );
      //   // controller.search(
      //   //   value: text,
      //   //   onFailure: (
      //   //     String message,
      //   //     DialogTypeEnum dialogTypeEnum,
      //   //   ) async {
      //   //     await context.showAlertDialog(
      //   //       message: message,
      //   //       dialogTypeEnum: dialogTypeEnum,
      //   //     );
      //   //   },
      //   // );
      // },
      prefixIconData: Icons.search,
      suffixIconData: searchText.isEmpty ? null : Icons.clear,
      onSuffixIconTap: () {
        final controller = ref.read(
          adsControllerProvider.notifier,
        );
        controller.updateSearchText(
          searchText: '',
        );
      },
      textAlign: TextAlign.start,
    );
  }
}