import 'package:ads_mah_mobile/app/core/data/remote_data_state.dart';
import 'package:ads_mah_mobile/app/core/error/exceptions.dart';
import 'package:ads_mah_mobile/app/core/network/api_caller.dart';
import 'package:ads_mah_mobile/app/core/network_response/network_response.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_urls.dart';
import 'package:ads_mah_mobile/app/features/auth/application/auth_service.dart';

import '../models/remote/response/products_get_all_response_dto.dart';
import '../models/remote/response/products_get_response_dto.dart';

abstract class ProductsRemoteDataSource {
  Future<RemoteDataState<ProductsGetResponseDto>?> get({
    required String id,
    required String? storeId,
    required String? storeBranchId,
    required bool includeStore,
    required bool shouldCalcDeliveryInfo,
    required double? longitude,
    required double? latitude,
  });

  Future<RemoteDataState<List<ProductsGetAllResponseDto>>?> getAll({
    required int pageSize,
    required int pageNumber,
    required bool withPaging,
    required String? search,
    required bool includeStore,
    required bool shouldCalcDeliveryInfo,
    required String? storeId,
    required String? storeBranchId,
    required bool onlyWithoutStore,
    required String? categoriesIds,
    required double? longitude,
    required double? latitude,
    required bool? isFavorite,
  });
}

class ProductsRemoteDataSourceImpl implements ProductsRemoteDataSource {
  final ApiCaller apiCaller;
  final AuthService authService;

  ProductsRemoteDataSourceImpl({
    required this.apiCaller,
    required this.authService,
  });

  @override
  Future<RemoteDataState<ProductsGetResponseDto>?> get({
    required String id,
    required String? storeId,
    required String? storeBranchId,
    required bool includeStore,
    required bool shouldCalcDeliveryInfo,
    required double? longitude,
    required double? latitude,
  }) async {
    RemoteDataState<ProductsGetResponseDto>? dataState;

    await apiCaller.get(
      token: await authService.token,
      url: AppUrls.productsGet(
        id: id,
        storeId: storeId,
        storeBranchId: storeBranchId,
        includeStore: includeStore,
        shouldCalcDeliveryInfo: shouldCalcDeliveryInfo,
        longitude: longitude,
        latitude: latitude,
      ),
      onSuccess: (dynamic data) {
        final networkResponse =
        NetworkResponse.fromJson<ProductsGetResponseDto>(
          data,
          ProductsGetResponseDto.fromJson,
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
      onError: (String? key,
          String message,) {
        throw ServerException(
          key: key,
          message: message,
        );
      },
    );

    return dataState;
  }

  @override
  Future<RemoteDataState<List<ProductsGetAllResponseDto>>?> getAll({
    required int pageSize,
    required int pageNumber,
    required bool withPaging,
    required String? search,
    required bool includeStore,
    required bool shouldCalcDeliveryInfo,
    required String? storeId,
    required String? storeBranchId,
    required bool onlyWithoutStore,
    required String? categoriesIds,
    required double? longitude,
    required double? latitude,
    required bool? isFavorite,
  }) async {
    RemoteDataState<List<ProductsGetAllResponseDto>>? dataState;

    await apiCaller.get(
      url: AppUrls.productsGetAll(
        pageSize: pageSize,
        pageNumber: pageNumber,
        withPaging: withPaging,
        search: search,
        includeStore: includeStore,
        shouldCalcDeliveryInfo: shouldCalcDeliveryInfo,
        storeId: storeId,
        storeBranchId: storeBranchId,
        onlyWithoutStore: onlyWithoutStore,
        categoriesIds: categoriesIds,
        longitude: longitude,
        latitude: latitude,
        isFavorite: isFavorite,
      ),
      token: await authService.token,
      onSuccess: (dynamic data) {
        final networkResponse =
        NetworkResponse.fromJson<ProductsGetAllResponseDto>(
          data,
          ProductsGetAllResponseDto.fromJson,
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
      onError: (String? key,
          String message,) {
        throw ServerException(
          key: key,
          message: message,
        );
      },
    );

    return dataState;
  }
}
