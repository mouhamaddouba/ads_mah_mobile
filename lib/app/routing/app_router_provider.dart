import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'app_router_utils.dart';

final goRouterProvider = Provider<GoRouter>(
  (ref) => AppRouterUtils.router,
);
