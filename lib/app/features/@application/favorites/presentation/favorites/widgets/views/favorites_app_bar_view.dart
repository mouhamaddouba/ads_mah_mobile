import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/themes/providers/is_dark_mode_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_back_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_notifications_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class FavoritesAppBarView extends ConsumerWidget {
  const FavoritesAppBarView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isDarkMode = ref.watch(
      isDarkModeProvider,
    );

    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        // Back
        // AppBackWidget(),

        // Title
        Expanded(
          child: AppTextWidget(
            context.localization.favorites,
            textAlign: TextAlign.start,
            fontSize: context.theme.textTheme.headlineSmall!.fontSize!,
            textColor: context.theme.textTheme.headlineSmall!.color,
            fontWeight: context.theme.textTheme.headlineSmall!.fontWeight!,
          ),
        ),

        // Notifications
        AppNotificationsWidget(
          backgroundColor: context.theme.scaffoldBackgroundColor,
          iconColor: isDarkMode ? context.theme.colorScheme.onPrimary : context.theme.colorScheme.primary,
          isFilled: false,
        ),
      ],
    );
  }
}
