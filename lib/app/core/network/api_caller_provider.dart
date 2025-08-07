import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'api_caller.dart';

final apiCallerProvider = Provider<ApiCaller>(
  (ref) {
    return ApiCaller.getInstance(
      ref: ref,
    );
  },
);
