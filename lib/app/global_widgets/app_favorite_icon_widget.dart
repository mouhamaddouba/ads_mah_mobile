import 'package:ads_mah_mobile/app/core/env/env_ui_configs.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/@application/favorites/providers/favorites_service_provider.dart';
import 'package:ads_mah_mobile/app/features/auth/providers/auth_service_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../routing/app_router_routes.dart';
import 'app_default_dialog_widget.dart';
import 'app_ripple_widget.dart';

class AppFavoriteIconWidget extends HookConsumerWidget {
  final String itemType;
  final String itemId;
  final String? notes;
  final bool isSelected;
  final bool withBackground;
  final Color? backgroundColor;
  final double? size;

  const AppFavoriteIconWidget({
    super.key,
    required this.itemType,
    required this.itemId,
    this.notes,
    required this.isSelected,
    this.withBackground = false,
    this.backgroundColor,
    this.size,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {

    if (!EnvUiConfigs.areFavoritesShown) {
      return SizedBox.shrink();
    }

    final isSelectedState = useState<bool>(
      isSelected,
    );

    useEffect(
      () {
        if (isSelected != isSelectedState.value) {
          isSelectedState.value = isSelected;
        }

        return null;
      },
      [
        isSelected,
      ],
    );

    final icon = AppIconWidget(
      iconData: isSelectedState.value ? Icons.favorite : Icons.favorite_border_outlined,
      size: size ?? AppDimensions.iconSize22,
      color: AppColors.red01,
    );

    return AppRippleWidget(
      onTap: () async {
        final authService = ref.read(
          authServiceProvider,
        );
        final isGuest = await authService.isGuest;
        if (isGuest) {
          return context.showAlertDialog(
            message: context.localization.youMustLogin,
            textOk: context.localization.register,
            onOk: () {
              context.goNamed(
                AppRouterEnum.login.name,
              );
            },
            onCancel: () {
              context.pop();
            },
          );
        }

        final favoritesService = ref.read(
          favoritesServiceProvider,
        );
        favoritesService.toggle(
          itemType: itemType,
          itemId: itemId,
          notes: notes,
          onSuccess: (
            String message,
          ) {
            isSelectedState.value = !isSelectedState.value;
          },
          onFailure: (
            String message,
            DialogTypeEnum dialogTypeEnum,
          ) async {
            await context.showAlertDialog(
              message: message,
              dialogTypeEnum: dialogTypeEnum,
            );
          },
        );
      },
      child: !withBackground
          ? icon
          : Ink(
              decoration: BoxDecoration(
                color: backgroundColor ?? AppColors.transparent,
                borderRadius: BorderRadius.circular(
                  AppDimensions.radius08,
                ),
              ),
              height: AppDimensions.height40,
              width: AppDimensions.width40,
              child: icon,
            ),
    );
  }
}
