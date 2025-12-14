// import 'package:hooks_riverpod/hooks_riverpod.dart';
//
// import '../domain/use_cases/notifications_get_use_case.dart';
// import 'notifications_repository_provider.dart';
//
// final notificationsGetUseCaseProvider = Provider.autoDispose<NotificationsGetUseCase>(
//   (ref) {
//     final notificationsRepository = ref.read(
//       notificationsRepositoryProvider,
//     );
//
//     return NotificationsGetUseCase(
//       repository: notificationsRepository,
//     );
//   },
// );