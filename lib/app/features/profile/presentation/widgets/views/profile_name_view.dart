import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/profile/presentation/providers/profile_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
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
    final user = ref.watch(
      profileControllerProvider.select(
        (value) => value.user,
      ),
    );

    final username = user?.username ?? '';

    return AppTextWidget(
      username,
      fontWeight: FontWeight.w600,
      fontSize: AppDimensions.fontSize20,
      maxLines: 1,
    );
  }
}