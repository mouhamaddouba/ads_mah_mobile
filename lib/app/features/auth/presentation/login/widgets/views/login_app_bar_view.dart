import 'package:ads_mah_mobile/app/features/knowledge_bases/widgets/knowledge_base_widget.dart';
import 'package:flutter/material.dart';

class LoginAppBarView extends StatelessWidget {
  const LoginAppBarView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        // KnowledgeBase
        KnowledgeBaseWidget(),
      ],
    );
  }
}
