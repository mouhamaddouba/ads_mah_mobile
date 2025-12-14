// import 'package:ads_mah_mobile/app/features/medias/domain/entities/mappers/media_mappers.dart';
//
// import '../../../data/models/local/notification_entity.dart';
// import '../../../data/models/remote/response/notifications_get_all_response_dto.dart';
// import '../../../data/models/remote/response/notifications_get_response_dto.dart';
// import '../notification.dart';
//
// extension NotificationsGetResponseDtoExtensions on NotificationsGetResponseDto {
//   Notification get toDomain => Notification(
//         id: id,
//         title: title,
//         content: content,
//         type: type,
//         createdAt: createdAt,
//         topics: topics,
//         image: image?.toDomain,
//         updatedAt: null,
//         deletedAt: null,
//         createdById: null,
//         updatedById: null,
//         deletedById: null,
//         isVisible: true,
//         displayOrder: 0,
//       );
// }
//
// extension NotificationEntityExtensions on NotificationEntity {
//   Notification get toDomain => Notification(
//         id: id,
//         title: title,
//         content: content,
//         type: type,
//         createdAt: createdAt,
//         topics: topics,
//         image: image?.toDomain,
//         updatedAt: updatedAt,
//         deletedAt: deletedAt,
//         createdById: createdById,
//         updatedById: updatedById,
//         deletedById: deletedById,
//         isVisible: isVisible,
//         displayOrder: displayOrder,
//       );
// }
//
// extension NotificationExtensions on Notification {
//   NotificationEntity get toEntity => NotificationEntity(
//         id: id,
//         title: title,
//         content: content,
//         type: type,
//         createdAt: createdAt,
//         topics: topics,
//         image: image?.toEntity,
//         updatedAt: null,
//         deletedAt: null,
//         createdById: null,
//         updatedById: null,
//         deletedById: null,
//         isVisible: true,
//         displayOrder: 0,
//       );
// }
//
// extension NotificationsGetAllResponseDtoExtensions on NotificationsGetAllResponseDto {
//   Notification get toDomain => Notification(
//         id: id,
//         title: title,
//         content: '',
//         type: type,
//         createdAt: createdAt,
//         topics: topics,
//         image: image?.toDomain,
//         updatedAt: null,
//         deletedAt: null,
//         createdById: null,
//         updatedById: null,
//         deletedById: null,
//         isVisible: true,
//         displayOrder: 0,
//       );
// }
//
// extension ListNotificationsGetResponseDtoExtensions on List<NotificationsGetResponseDto> {
//   List<Notification> get toDomainList => map(
//         (element) => element.toDomain,
//       ).toList();
// }
//
// extension ListNotificationEntityExtensions on List<NotificationEntity> {
//   List<Notification> get toDomainList => map(
//         (element) => element.toDomain,
//       ).toList();
// }
//
// extension ListNotificationsGetAllResponseDtoExtensions on List<NotificationsGetAllResponseDto> {
//   List<Notification> get toDomainList => map(
//         (element) => element.toDomain,
//       ).toList();
// }
//
// extension ListNotificationtExtensions on List<Notification> {
//   List<NotificationEntity> get toEntities => map(
//         (element) => element.toEntity,
//       ).toList();
// }