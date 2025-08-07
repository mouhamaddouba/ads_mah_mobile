import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';

import '../../core/values/app_colors.dart';

class AppFutureDataWidget<T> extends StatelessWidget {
  final Future<T> future;
  final Widget Function(
    BuildContext context,
    T data,
  ) builder;
  final Widget? loadingWidget;
  final Widget? errorWidget;
  final bool withLoading;

  const AppFutureDataWidget({
    super.key,
    required this.future,
    required this.builder,
    this.loadingWidget,
    this.errorWidget,
    this.withLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<T>(
      future: future,
      builder: (context, snapshot) {
        if (withLoading && snapshot.connectionState == ConnectionState.waiting) {
          return loadingWidget ??
              const Center(
                child: AppProgressWidget(),
              );
        }

        if (snapshot.hasError) {
          return errorWidget ??
              Center(
                child: AppTextWidget(
                  'Error: ${snapshot.error}',
                  textColor: AppColors.red01,
                ),
              );
        }

        if (snapshot.data != null) {
          return builder(
            context,
            snapshot.data as T,
          );
        }

        return const SizedBox.shrink();
      },
    );
  }
}
