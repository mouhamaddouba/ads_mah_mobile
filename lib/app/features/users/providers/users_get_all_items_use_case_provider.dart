import 'package:ads_mah_mobile/app/features/users/domain/use_cases/users_get_all_items_use_case.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'users_repository_provider.dart';

final usersGetAllItemsUseCaseProvider = Provider.autoDispose<UsersGetAllItemsUseCase>(
  (ref) {
    final usersRepository = ref.read(
      usersRepositoryProvider,
    );

    return UsersGetAllItemsUseCase(
      repository: usersRepository,
    );
  },
);
