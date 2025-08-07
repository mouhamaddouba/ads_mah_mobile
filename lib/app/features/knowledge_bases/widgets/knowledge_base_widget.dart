import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_button_widget.dart';
import 'package:ads_mah_mobile/app/routing/app_router_routes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class KnowledgeBaseWidget extends ConsumerWidget {
  const KnowledgeBaseWidget({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return const SizedBox.shrink();

    return Tooltip(
      message: context.localization.knowledgeBases,
      child: AppIconButtonWidget(
        iconData: Icons.question_mark_rounded,
        onTap: () {
          context.pushNamed(
            AppRouterEnum.knowledgeBases.name,
          );
        },
        backgroundColor: AppColors.transparent,
        iconSize: AppDimensions.iconSize30,
      ),
    );
  }
}
