import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../data/data_sources/users_local_data_source.dart';

final usersLocalDataSourceProvider = Provider.autoDispose<UsersLocalDataSource>(
  (ref) {
    return UsersLocalDataSourceImpl();
  },
);
