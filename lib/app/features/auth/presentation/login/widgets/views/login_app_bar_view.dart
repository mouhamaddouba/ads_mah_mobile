import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_back_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class LoginAppBarView extends StatelessWidget {
  const LoginAppBarView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Row(
      // mainAxisAlignment: MainAxisAlignment.end,
      children: [
        // KnowledgeBase
        // KnowledgeBaseWidget(),

        // Back
        const AppBackWidget(),

        // Space
        const Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Leading
        // AppDrawerWidget(
        //   openDrawer: openDrawer,
        // ),

        // Space
        // const Gap(
        //   AppDimensions.marginOrPadding10,
        // ),

      ],
    );
  }
}