import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/enums/app_menu_item_enum.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_menu_item_widget.dart';
import 'package:flutter/material.dart';

class AppMenuWidget extends StatelessWidget {
  final void Function() onEditTap;
  final void Function() onDeleteTap;

  const AppMenuWidget({
    super.key,
    required this.onEditTap,
    required this.onDeleteTap,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return PopupMenuButton(
      padding: EdgeInsets.zero,
      elevation: AppDimensions.elevation02,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(
          AppDimensions.radius08,
        ),
      ),
      onSelected: (value) async {
        if (value == AppMenuItemEnum.edit) {
          onEditTap();
        } else if (value == AppMenuItemEnum.delete) {
          onDeleteTap();
        }
      },
      itemBuilder: (BuildContext context) {
        return [
          // Edit
          AppMenuItemWidget.build(
            text: context.localization.edit,
            textColor: context.theme.textTheme.titleMedium!.color!,
            fontWeight: FontWeight.w500,
            fontSize: AppDimensions.fontSize14,
            iconData: Icons.edit_outlined,
            size: AppDimensions.iconSize16,
            iconColor: context.theme.textTheme.titleMedium!.color!,
            value: AppMenuItemEnum.edit,
          ),

          // Delete
          AppMenuItemWidget.build(
            text: context.localization.delete,
            textColor: context.theme.textTheme.titleMedium!.color!,
            fontWeight: FontWeight.w500,
            fontSize: AppDimensions.fontSize14,
            iconData: Icons.delete_outline,
            size: AppDimensions.iconSize16,
            iconColor: context.theme.textTheme.titleMedium!.color!,
            value: AppMenuItemEnum.delete,
          ),
        ];
      },
      icon: AppIconWidget(
        iconData: Icons.more_vert_sharp,
        color: context.theme.textTheme.titleMedium!.color!,
        size: AppDimensions.iconSize24,
      ),
    );
  }
}
