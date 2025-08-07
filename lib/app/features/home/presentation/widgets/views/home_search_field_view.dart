import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../hooks/home_search_hook.dart';
import '../../providers/home_controller_provider.dart';

class HomeSearchFieldView extends HookConsumerWidget {
  const HomeSearchFieldView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final searchText = ref.watch(
      homeControllerProvider.select(
        (value) => value.search,
      ),
    );

    final searchTextEditingController = useHomeSearch(
      ref: ref,
      initialText: searchText,
    );

    useEffect(
      () {
        if (searchText != searchTextEditingController.text) {
          searchTextEditingController.text = searchText;
        }

        return null;
      },
      [
        searchText,
      ],
    );

    return AppTextFieldWidget(
      hintText: context.localization.search,
      textController: searchTextEditingController,
      maxLines: 1,
      textInputAction: TextInputAction.search,
      onFieldSubmitted: (
        String text,
      ) {
        // final controller = ref.read(
        //   homeControllerProvider.notifier,
        // );
        // controller.search(
        //   value: text,
        //   onFailure: (
        //     String message,
        //     DialogTypeEnum dialogTypeEnum,
        //   ) async {
        //     await context.showAlertDialog(
        //       message: message,
        //       dialogTypeEnum: dialogTypeEnum,
        //     );
        //   },
        // );
      },
      prefixIconData: Icons.search,
      suffixIconData: searchText.isEmpty ? null : Icons.clear,
      onSuffixIconTap: () {
        // final controller = ref.read(
        //   homeControllerProvider.notifier,
        // );
        // controller.clearSearch(
        //   controller: searchTextEditingController,
        //   onFailure: (
        //     String message,
        //     DialogTypeEnum dialogTypeEnum,
        //   ) async {
        //     await context.showAlertDialog(
        //       message: message,
        //       dialogTypeEnum: dialogTypeEnum,
        //     );
        //   },
        // );
      },
      textAlign: TextAlign.start,
    );
  }
}
