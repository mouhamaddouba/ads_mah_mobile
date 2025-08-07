import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/generic/general_operations_sheet/widgets/general_operations_sheet_operation_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'providers/general_operations_sheet_controller_provider.dart';

class GeneralOperationSheetContent extends ConsumerWidget {
  final void Function()? onCut;
  final void Function()? onCopy;
  final void Function()? onPaste;
  final void Function()? onDelete;
  final void Function()? onEdit;
  final void Function()? onAdd;
  final void Function()? onShowContent;

  const GeneralOperationSheetContent({
    super.key,
    required this.onCut,
    required this.onCopy,
    required this.onPaste,
    required this.onDelete,
    required this.onEdit,
    required this.onAdd,
    required this.onShowContent,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final withCut = ref.watch(
      generalOperationSheetControllerProvider.select(
        (value) => value.withCut,
      ),
    );

    final withCopy = ref.watch(
      generalOperationSheetControllerProvider.select(
        (value) => value.withCopy,
      ),
    );

    final withDelete = ref.watch(
      generalOperationSheetControllerProvider.select(
        (value) => value.withDelete,
      ),
    );

    final withPaste = ref.watch(
      generalOperationSheetControllerProvider.select(
        (value) => value.withPaste,
      ),
    );

    final withEdit = ref.watch(
      generalOperationSheetControllerProvider.select(
        (value) => value.withEdit,
      ),
    );

    final withAdd = ref.watch(
      generalOperationSheetControllerProvider.select(
        (value) => value.withAdd,
      ),
    );

    final withShowContent = ref.watch(
      generalOperationSheetControllerProvider.select(
        (value) => value.withShowContent,
      ),
    );

    return ListView(
      shrinkWrap: true,
      children: [
        // Cut
        if (withCut)
          GeneralOperationsSheetOperationWidget(
            title: context.localization.cut,
            iconData: Icons.cut_outlined,
            onTap: onCut,
          ),

        // Copy
        if (withCopy)
          GeneralOperationsSheetOperationWidget(
            title: context.localization.copy,
            iconData: Icons.copy_outlined,
            onTap: onCopy,
          ),

        // Paste
        if (withPaste)
          GeneralOperationsSheetOperationWidget(
            title: context.localization.paste,
            iconData: Icons.paste_outlined,
            onTap: onPaste,
          ),

        // Delete
        if (withDelete)
          GeneralOperationsSheetOperationWidget(
            title: context.localization.delete,
            iconData: Icons.delete_outline_rounded,
            onTap: onDelete,
            color: AppColors.red01,
          ),

        // Edit
        if (withEdit)
          GeneralOperationsSheetOperationWidget(
            title: context.localization.edit,
            iconData: Icons.edit_outlined,
            onTap: onEdit,
          ),

        // Add
        if (withAdd)
          GeneralOperationsSheetOperationWidget(
            title: context.localization.add,
            iconData: Icons.add,
            onTap: onAdd,
          ),

        // Show content
        if (withShowContent)
          GeneralOperationsSheetOperationWidget(
            title: context.localization.contentLinkings,
            iconData: Icons.link_rounded,
            onTap: onShowContent,
          ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding16,
        ),
      ],
    );
  }
}
