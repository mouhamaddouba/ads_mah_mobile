// import 'package:dartz/dartz.dart';
// import 'package:ads_mah_mobile/app/core/data/data_state.dart';
// import 'package:ads_mah_mobile/app/core/error/exception_mappers.dart';
// import 'package:ads_mah_mobile/app/core/error/exceptions.dart';
// import 'package:ads_mah_mobile/app/core/error/failures.dart';
// import 'package:ads_mah_mobile/app/core/log/app_log_utils.dart';
// import 'package:ads_mah_mobile/app/core/utils/app_network_utils.dart';
// import 'package:ads_mah_mobile/app/features/notifications/domain/entities/mappers/notification_mappers.dart';
//
// import '../../domain/entities/notification.dart';
// import '../../domain/repositories/notifications_repository.dart';
// import '../data_sources/notifications_local_data_source.dart';
// import '../data_sources/notifications_remote_data_source.dart';
// import '../models/local/notification_entity.dart';
//
// class NotificationsRepositoryImpl implements NotificationsRepository {
//   final NotificationsRemoteDataSource _remoteDataSource;
//   final NotificationsLocalDataSource _localDataSource;
//
//   NotificationsRepositoryImpl({
//     required NotificationsRemoteDataSource remoteDataSource,
//     required NotificationsLocalDataSource localDataSource,
//   })  : _remoteDataSource = remoteDataSource,
//         _localDataSource = localDataSource;
//
//   @override
//   Future<Either<Failure, DataState<List<Notification>>>> getAll({
//     required int pageSize,
//     required int pageNumber,
//     required bool withPaging,
//     required String search,
//     required bool withDeleted,
//     required String topic,
//     required String type,
//   }) async {
//     try {
//       List<NotificationEntity> localData = [];
//
//       final isConnected = await AppNetworkUtilsImpl.instance.isConnected;
//       if (!isConnected) {
//         return Left(
//           NoInternetConnectionFailure(),
//         );
//       }
//
//       final remoteDataState = await _remoteDataSource.getAll(
//         pageSize: pageSize,
//         pageNumber: pageNumber,
//         withPaging: withPaging,
//         search: search,
//         withDeleted: withDeleted,
//         topic: topic,
//         type: type,
//       );
//
//       final domainDataList = remoteDataState!.data.toDomainList;
//
//       return Right(
//         DataState.done(
//           data: domainDataList,
//           paging: remoteDataState.pagedList,
//           key: remoteDataState.key,
//           message: remoteDataState.message,
//         ),
//       );
//     } on LocalException catch (exception) {
//       return Left(
//         exception.toFailure,
//       );
//     } on ServerException catch (exception) {
//       return Left(
//         exception.toFailure,
//       );
//     } catch (exception) {
//       AppLogUtils.errorLog(
//         exception: exception,
//       );
//
//       return Left(
//         Failure(
//           message: exception.toString(),
//         ),
//       );
//     }
//   }
//
//   @override
//   Future<Either<Failure, DataState<Notification>>> get({
//     required String id,
//   }) async {
//     try {
//       NotificationEntity localData;
//
//       final isConnected = await AppNetworkUtilsImpl.instance.isConnected;
//       if (!isConnected) {
//         localData = await _localDataSource.get(
//           id: id,
//         );
//
//         return Right(
//           DataState.done(
//             data: localData.toDomain,
//             key: '',
//             message: '',
//           ),
//         );
//       }
//
//       final remoteDataState = await _remoteDataSource.get(
//         id: id,
//       );
//
//       final domainData = remoteDataState!.data.toDomain;
//
//       final entity = domainData.toEntity;
//       await _localDataSource.save(
//         item: entity,
//       );
//
//       return Right(
//         DataState.done(
//           data: remoteDataState.data.toDomain,
//           paging: remoteDataState.pagedList,
//           key: remoteDataState.key,
//           message: remoteDataState.message,
//         ),
//       );
//     } on LocalException catch (exception) {
//       return Left(
//         exception.toFailure,
//       );
//     } on ServerException catch (exception) {
//       return Left(
//         exception.toFailure,
//       );
//     } catch (exception) {
//       AppLogUtils.errorLog(
//         exception: exception,
//       );
//
//       return Left(
//         Failure(
//           message: exception.toString(),
//         ),
//       );
//     }
//   }
// }