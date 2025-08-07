import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/generic/contact_us_sheet/widgets/contact_us_sheet_social_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'providers/contact_us_sheet_controller_provider.dart';
import 'providers/contact_us_sheet_social_index_provider.dart';

class ContactUsSheetContent extends ConsumerWidget {
  const ContactUsSheetContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final socials = ref.watch(
      contactUsSheetControllerProvider.select(
        (value) => value.socials,
      ),
    );

    if (socials.isEmpty) {
      return const SizedBox.shrink();
    }

    return ListView(
      shrinkWrap: true,
      children: [
        for (int index = 0; index < socials.length; index++)
          ProviderScope(
            overrides: [
              contactUsSheetSocialIndexProvider.overrideWithValue(
                index,
              ),
            ],
            child: const ContactUsSheetSocialWidget(),
          ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding16,
        ),
      ],
    );
  }
}
