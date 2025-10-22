import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/features/knowledge_bases/widgets/knowledge_base_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_back_widget.dart';
import 'package:flutter/material.dart';

class ForgotPasswordAppBarView extends StatelessWidget {
  const ForgotPasswordAppBarView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Back
        // AppBackWidget(
        //   backgroundColor: context.backgroundForSplashAndAuthPages,
        //   color: context.theme.colorScheme.primary,
        // ),

        // KnowledgeBase
        KnowledgeBaseWidget(),
      ],
    );
  }
}