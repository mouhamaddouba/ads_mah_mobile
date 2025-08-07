import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/widget_ref_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/profile/presentation/providers/profile_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class ProfileSubmitView extends ConsumerWidget {
  const ProfileSubmitView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isSubmitButtonEnabled = ref.watch(
      profileControllerProvider.select(
        (value) => value.isSubmitButtonEnabled,
      ),
    );

    final isLoading = ref.watch(
      profileControllerProvider.select(
        (value) => value.isLoading,
      ),
    );

    final isEditingMode = ref.watch(
      profileControllerProvider.select(
        (value) => value.isEditingMode,
      ),
    );

    if (!isEditingMode) {
      return const SizedBox.shrink();
    }

    if (isLoading) {
      return const Padding(
        padding: EdgeInsetsDirectional.all(
          AppDimensions.marginOrPadding16,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AppProgressWidget(),
          ],
        ),
      );
    }

    return Padding(
      padding: const EdgeInsetsDirectional.all(
        AppDimensions.marginOrPadding16,
      ),
      child: AppButtonWidget(
        text: context.localization.save,
        isGradient: true,
        disabled: !isSubmitButtonEnabled,
        onPressed: () async {
          ref
              .read(
            profileControllerProvider.notifier,
          )
              .update(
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
            onSuccess: (String message) {
              ref.showToast(
                message,
                context,
              );
            },
          );
        },
      ),
    );
  }
}
