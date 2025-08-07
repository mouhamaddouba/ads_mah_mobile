import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:flutter/material.dart';

import '../global_widgets/app_empty_placeholder_widget.dart';

class AppNotFoundPage extends StatelessWidget {
  const AppNotFoundPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: AppEmptyPlaceholderWidget(
        message: '404 - Page not found!'.hardcoded,
      ),
    );
  }
}
