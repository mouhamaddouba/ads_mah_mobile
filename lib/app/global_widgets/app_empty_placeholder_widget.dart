import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/routing/app_router_routes.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../routing/app_router_provider.dart';
import 'app_text_widget.dart';

class AppEmptyPlaceholderWidget extends ConsumerWidget {
  final String message;

  const AppEmptyPlaceholderWidget({
    super.key,
    required this.message,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return Padding(
      padding: const EdgeInsets.all(
        AppDimensions.marginOrPadding16,
      ),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Message
            AppTextWidget(
              message,
              textStyle: context.theme.textTheme.headlineMedium,
              textAlign: TextAlign.center,
            ),

            // Space
            const Gap(
              AppDimensions.marginOrPadding30,
            ),

            AppButtonWidget(
              isGradient: true,
              onPressed: () {
                ref
                    .read(
                      goRouterProvider,
                    )
                    .goNamed(
                      AppRouterEnum.root.name,
                    );
              },
              text: 'Go Home'.hardcoded,
            )
          ],
        ),
      ),
    );
  }
}
