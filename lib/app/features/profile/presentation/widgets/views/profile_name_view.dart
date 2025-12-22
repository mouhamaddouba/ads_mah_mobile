import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/auth/domain/entities/auth_user_data.dart';
import 'package:ads_mah_mobile/app/features/auth/providers/auth_user_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/riverpod/app_async_value_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class ProfileNameView extends ConsumerWidget {
  const ProfileNameView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    // final user = ref.watch(
    //   profileControllerProvider.select(
    //     (value) => value.user,
    //   ),
    // );

    final asyncAuthUser = ref.watch(
      authUserProvider,
    );

    return AppAsyncValueWidget(
      value: asyncAuthUser,
      data: (
        AuthUserData? authUser,
      ) {
        final username = authUser?.username ?? '';

        return AppTextWidget(
          username,
          fontWeight: FontWeight.w600,
          fontSize: AppDimensions.fontSize20,
          maxLines: 1,
        );
      },
    );
  }
}