// import 'package:hooks_riverpod/hooks_riverpod.dart';
//
// import '../domain/use_cases/notifications_get_all_use_case.dart';
// import 'notifications_repository_provider.dart';
//
// final notificationsGetAllUseCaseProvider = Provider.autoDispose<NotificationsGetAllUseCase>(
//   (ref) {
//     final notificationsRepository = ref.read(
//       notificationsRepositoryProvider,
//     );
//
//     return NotificationsGetAllUseCase(
//       repository: notificationsRepository,
//     );
//   },
// );