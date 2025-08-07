import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../domain/use_cases/platform_initialization_use_case.dart';
import 'platform_initialization_facade_provider.dart';

final platformInitializationUseCaseProvider = Provider<PlatformInitializationUseCase>(
  (ref) {
    final facade = ref.read(
      platformInitializationFacadeProvider,
    );

    return PlatformInitializationUseCase(
      service: facade,
    );
  },
);
