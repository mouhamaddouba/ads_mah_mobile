import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/@application/favorites/presentation/favorites/providers/favorites_controller_provider.dart';
import 'package:ads_mah_mobile/app/features/auth/providers/auth_service_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_guest_mode_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'widgets/views/favorites_list_view.dart';
import 'widgets/views/favorites_favorite_types_list_view.dart';

class FavoritesContent extends ConsumerWidget {
  const FavoritesContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    if (true) {
      return Center(
        child: AppTextWidget(
          context.localization.favorites,
        ),
      );
    }

    final isGuest = ref.watch(
      favoritesControllerProvider.select(
        (value) => value.isGuest,
      ),
    );

    if (isGuest) {
      return AppGuestModeWidget();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Tabs
        // FavoritesFavoriteTypesListView(),
        //
        // Space
        // Gap(
        //   AppDimensions.marginOrPadding16,
        // ),

        // Favorites
        Expanded(
          child: FavoritesListView(),
        ),
      ],
    );
  }
}
