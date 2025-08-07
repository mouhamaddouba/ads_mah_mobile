import 'package:flutter/material.dart';

import '../core/values/app_dimensions.dart';
import 'app_no_data_found_widget.dart';
import 'app_progress_widget.dart';

class AppPagingProgressWidget extends StatelessWidget {
  final bool isLoading;

  const AppPagingProgressWidget({
    super.key,
    this.isLoading = true,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Container(
      margin: const EdgeInsets.only(
        top: AppDimensions.marginOrPadding16,
        bottom: AppDimensions.marginOrPadding24,
      ),
      child: Center(
        child: isLoading ? AppProgressWidget() : const AppNoDataFoundWidget(),
      ),
    );
  }
}
