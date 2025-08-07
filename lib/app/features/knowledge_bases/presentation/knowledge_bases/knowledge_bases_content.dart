import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_no_data_found_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'providers/knowledge_bases_controller_provider.dart';
import 'widgets/views/knowledge_bases_list_view.dart';

class KnowledgeBasesContent extends ConsumerWidget {
  const KnowledgeBasesContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // KnowledgeBases list
        Consumer(
          builder: (
            BuildContext context,
            WidgetRef ref,
            Widget? widget,
          ) {
            final viewModels = ref.watch(
              knowledgeBasesControllerProvider.select(
                (value) => value.viewModels,
              ),
            );

            return Expanded(
              child: viewModels.isEmpty
                  ? AppNoDataFoundWidget(
                      onRefresh: () {
                        final controller = ref.read(
                          knowledgeBasesControllerProvider.notifier,
                        );
                        controller.refresh(
                          onFailure: (
                            String message,
                            DialogTypeEnum dialogTypeEnum,
                          ) async {
                            await context.showAlertDialog(
                              message: message,
                              dialogTypeEnum: dialogTypeEnum,
                              onOk: () {
                                context.pop();
                              },
                            );
                          },
                        );
                      },
                    )
                  : const KnowledgeBasesListView(),
            );
          },
        ),
      ],
    );
  }
}
