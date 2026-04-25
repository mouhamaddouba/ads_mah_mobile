import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import "package:ads_mah_mobile/app/core/extensions/widget_ref_extensions.dart";
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_search_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/knowledge_bases_controller_provider.dart';

class KnowledgeBasesAppBarView extends ConsumerWidget {
  const KnowledgeBasesAppBarView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return AppSearchBarWidget(
      title: context.localization.knowledgeBases,
      onSearch: (
        String? text,
      ) {
        final controller = ref.read(
          knowledgeBasesControllerProvider.notifier,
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
