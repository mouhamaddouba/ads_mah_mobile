import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/remote_data_state.dart';
import 'package:ads_mah_mobile/app/core/error/exceptions.dart';
import 'package:ads_mah_mobile/app/core/network/api_caller.dart';
import 'package:ads_mah_mobile/app/core/network_response/network_response.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_urls.dart';
import 'package:ads_mah_mobile/app/features/auth/application/auth_service.dart';

import '../models/remote/request/reviews_upsert_request_dto.dart';
import '../models/remote/response/reviews_delete_response_dto.dart';
import '../models/remote/response/reviews_get_all_response_dto.dart';
import '../models/remote/response/reviews_get_response_dto.dart';
import '../models/remote/response/reviews_upsert_response_dto.dart';

abstract class ReviewsRemoteDataSource {
  Future<RemoteDataState<Unit>?> upsert({
    required ReviewsUpsertRequestDto data,
  });

  Future<RemoteDataState<ReviewsDeleteResponseDto>?> delete({
    required String id,
  });

  Future<RemoteDataState<ReviewsGetResponseDto>?> get({
    required String id,
  });

  Future<RemoteDataState<List<ReviewsGetAllResponseDto>>?> getAll({
    required int pageSize,
    required int pageNumber,
    required bool withPaging,
    required String type,
    required String? orderId,
    required String? storeId,
    required String? productId,
    required String? productVariationId,
    required String? deliveryUserId,
    required bool onlyMine,
  });
}

class ReviewsRemoteDataSourceImpl implements ReviewsRemoteDataSource {
  final ApiCaller apiCaller;
  final AuthService authService;

  ReviewsRemoteDataSourceImpl({
    required this.apiCaller,
    required this.authService,
  });

  @override
  Future<RemoteDataState<Unit>?> upsert({
    required ReviewsUpsertRequestDto data,
  }) async {
    RemoteDataState<Unit>? dataState;

    await apiCaller.post(
      token: await authService.token,
      url: AppUrls.reviewsUpsert(),
      data: data.toJson(),
      onSuccess: (dynamic data) {
        final networkResponse = NetworkResponse.fromJson(
          data,
          null,
        );

        if (!networkResponse.isSuccess) {
          throw ServerException(
            message: networkResponse.message,
          );
        }

        dataState = RemoteDataState.done(
          data: unit,
          pagedList: null,
          key: networkResponse.key,
          message: networkResponse.message,
        );
      },
      onError: (String? key, String message) {
        throw ServerException(
          key: key,
          message: message,
        );
      },
    );

    return dataState;
  }

  @override
  Future<RemoteDataState<ReviewsDeleteResponseDto>?> delete({
    required String id,
  }) async {
    RemoteDataState<ReviewsDeleteResponseDto>? dataState;

    await apiCaller.delete(
      token: await authService.token,
      url: AppUrls.reviewsDelete(
        id: id,
      ),
      data: {},
      onSuccess: (dynamic data) {
        final networkResponse = NetworkResponse.fromJson<ReviewsDeleteResponseDto>(
          data,
          ReviewsDeleteResponseDto.fromJson,
        );

        if (!networkResponse.isSuccess) {
          throw ServerException(
            message: networkResponse.message,
          );
        }

        dataState = RemoteDataState.done(
          data: networkResponse.data ?? ReviewsDeleteResponseDto.defaultObj(),
          pagedList: networkResponse.paging,
          key: networkResponse.key,
          message: networkResponse.message,
        );
      },
      onError: (String? key, String message) {
        throw ServerException(
          key: key,
          message: message,
        );
      },
    );

    return dataState;
  }

  @override
  Future<RemoteDataState<ReviewsGetResponseDto>?> get({
    required String id,
  }) async {
    RemoteDataState<ReviewsGetResponseDto>? dataState;

    await apiCaller.get(
      token: await authService.token,
      url: AppUrls.reviewsGet(
        id: id,
      ),
      onSuccess: (dynamic data) {
        final networkResponse = NetworkResponse.fromJson<ReviewsGetResponseDto>(
          data,
          ReviewsGetResponseDto.fromJson,
        );

        if (!networkResponse.isSuccess) {
          throw ServerException(
            message: networkResponse.message,
          );
        }

        dataState = RemoteDataState.done(
          data: networkResponse.data!,
          pagedList: networkResponse.paging,
          key: networkResponse.key,
          message: networkResponse.message,
        );
      },
      onError: (String? key, String message) {
        throw ServerException(
          key: key,
          message: message,
        );
      },
    );

    return dataState;
  }

  @override
  Future<RemoteDataState<List<ReviewsGetAllResponseDto>>?> getAll({
    required int pageSize,
    required int pageNumber,
    required bool withPaging,
    required String type,
    required String? orderId,
    required String? storeId,
    required String? productId,
    required String? productVariationId,
    required String? deliveryUserId,
    required bool onlyMine,
  }) async {
    RemoteDataState<List<ReviewsGetAllResponseDto>>? dataState;

    await apiCaller.get(
      url: AppUrls.reviewsGetAll(
        pageSize: pageSize,
        pageNumber: pageNumber,
        withPaging: withPaging,
        type: type,
        orderId: orderId,
        storeId: storeId,
        productId: productId,
        productVariationId: productVariationId,
        deliveryUserId: deliveryUserId,
        onlyMine: onlyMine,
      ),
      token: await authService.token,
      onSuccess: (dynamic data) {
        final networkResponse = NetworkResponse.fromJson<ReviewsGetAllResponseDto>(
          data,
          ReviewsGetAllResponseDto.fromJson,
        );

        if (!networkResponse.isSuccess) {
          throw ServerException(
            message: networkResponse.message,
          );
        }

        dataState = RemoteDataState.done(
          data: networkResponse.dataList ?? [],
          pagedList: networkResponse.paging,
          key: networkResponse.key,
          message: networkResponse.message,
        );
      },
      onError: (String? key, String message) {
        throw ServerException(
          key: key,
          message: message,
        );
      },
    );

    return dataState;
  }
}
