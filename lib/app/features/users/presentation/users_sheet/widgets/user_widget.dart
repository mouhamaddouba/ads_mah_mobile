import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_ripple_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:ads_mah_mobile/app/routing/app_router_keys.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/users_sheet_controller_provider.dart';
import '../providers/users_sheet_user_index_provider.dart';

class UserWidget extends ConsumerWidget {
  const UserWidget({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final viewModels = ref.watch(
      usersSheetControllerProvider.select(
        (value) => value.viewModels,
      ),
    );

    final index = ref.read(
      usersSheetUserIndexProvider,
    );

    final viewModel = viewModels[index];

    final user = viewModel.data;
    final isSelected = viewModel.isSelected;

    return AppRippleWidget(
      onTap: () async {
        context.pop(
          {
            AppRouterKeys.user: user,
          },
        );
      },
      child: AppContainerWidget(
        width: context.width,
        border: !isSelected
            ? null
            : Border.all(
                color: context.theme.colorScheme.primary,
                width: AppDimensions.width01,
              ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Nickname
            AppTextWidget(
              user.nickName,
            ),

            // Info
            if (user.info.isNotNullOrEmpty)
              AppTextWidget(
                '(${user.info})',
                textColor: context.theme.colorScheme.primary,
              ),
          ],
        ),
      ),
    );
  }
}
