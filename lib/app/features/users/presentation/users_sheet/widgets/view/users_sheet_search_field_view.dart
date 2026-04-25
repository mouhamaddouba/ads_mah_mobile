import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import "package:ads_mah_mobile/app/core/extensions/widget_ref_extensions.dart";
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_search_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../../providers/users_sheet_controller_provider.dart';

class UsersSheetSearchFieldView extends HookConsumerWidget {
  const UsersSheetSearchFieldView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final searchText = ref.watch(
      usersSheetControllerProvider.select(
        (value) => value.search,
      ),
    );

    return AppSearchBarWidget(
      search: searchText ?? '',
      isSearching: true,
      withBack: false,
      onSearch: (
        String? text,
      ) {
        final controller = ref.read(
          usersSheetControllerProvider.notifier,
        );
        controller.search(
          searchText: text ?? '',
          onFailure: (
            String message,
            DialogTypeEnum dialogTypeEnum,
          ) async {
            await context.showAlertDialog(
              message: message,
              dialogTypeEnum: dialogTypeEnum,
              onOk: () {
                ref.router.pop();
              },
            );
          },
        );
      },
    );
  }
}
