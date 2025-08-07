import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../data/facades/platform_initialization_facade.dart';

final platformInitializationFacadeProvider = Provider<PlatformInitializationFacade>(
  (ref) {
    return PlatformInitializationFacade();
  },
);
