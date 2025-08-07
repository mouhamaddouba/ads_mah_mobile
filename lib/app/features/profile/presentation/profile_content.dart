import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'providers/profile_controller_provider.dart';
import 'widgets/views/info/general/profile_general_info_view.dart';
import 'widgets/views/profile_submit_view.dart';

class ProfileContent extends ConsumerWidget {
  const ProfileContent({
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

    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsetsDirectional.only(
                start: AppDimensions.marginOrPadding16,
                end: AppDimensions.marginOrPadding16,
              ),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    // General info
                    if (user != null) ProfileGeneralInfoView(),

                    // Space
                    if (user != null)
                      Gap(
                        AppDimensions.marginOrPadding16,
                      ),
                  ],
                ),
              ),
            ),
          ),

          // Submit
          const ProfileSubmitView(),
        ],
      ),
    );
  }
}
