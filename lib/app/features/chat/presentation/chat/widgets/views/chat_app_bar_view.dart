import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:flutter/material.dart';

/// App bar view for the chat list screen.
class ChatAppBarView extends StatelessWidget implements PreferredSizeWidget {
  const ChatAppBarView({
    super.key,
  });

  @override
  Size get preferredSize => const Size.fromHeight(
    kToolbarHeight,
  );

  @override
  Widget build(
    BuildContext context,
  ) {
    return AppBar(
      title: Text(
        context.localization.messages,
        style: context.theme.textTheme.titleLarge,
      ),
      centerTitle: true,
      backgroundColor: context.backgroundForSplashAndAuthPages,
      elevation: AppDimensions.zero,
    );
  }
}
