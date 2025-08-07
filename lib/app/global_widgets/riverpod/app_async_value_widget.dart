import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../app_error_widget.dart';

class AppAsyncValueWidget<T> extends StatelessWidget {
  final AsyncValue<T> value;
  final Widget Function(
    T data,
  ) data;

  const AppAsyncValueWidget({
    super.key,
    required this.value,
    required this.data,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return value.when(
      data: data,
      error: (
        Object error,
        StackTrace stackTrace,
      ) =>
          Center(
        child: AppErrorWidget(
          message: error.toString(),
        ),
      ),
      loading: () => const Center(
        child: AppProgressWidget(),
      ),
    );
  }
}
