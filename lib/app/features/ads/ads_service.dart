import 'dart:convert';

import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/extensions/nullable_iterable_extensions.dart';
import 'package:ads_mah_mobile/app/core/utils/app_json_utils.dart';
import 'package:ads_mah_mobile/app/core/utils/app_print_utils.dart';
import 'package:ads_mah_mobile/app/core/utils/media/app_image_video_utils.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_urls.dart';
import 'package:ads_mah_mobile/app/features/ads/core/values/constants/ads_constants.dart';
import 'package:ads_mah_mobile/app/features/auth/providers/auth_service_provider.dart';
import 'package:ads_mah_mobile/app/features/categories/domain/entities/category.dart';
import 'package:ads_mah_mobile/app/features/categories/domain/entities/selectable_category_spec_value.dart';
import 'package:ads_mah_mobile/app/graph_ql/ads/graph_ql_ads_mutations.dart';
import 'package:ads_mah_mobile/app/graph_ql/graph_ql_service_provider.dart';
import 'package:ads_mah_mobile/l10n/providers/app_localizations_provider.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart' as dio;
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../core/network/api_caller_provider.dart';
import '../../graph_ql/ads/graph_ql_ads_queries.dart';
import 'ads_service_helper.dart';
import 'core/values/enums/ad_status_enum.dart';
import 'core/values/enums/ad_type_enum.dart';
import 'core/values/enums/ads_sort_type_enum.dart';
import 'domain/entities/ad.dart';
import 'domain/entities/ad_image.dart';
import 'providers/ads_delete_changes_tracking_provider.dart';
import 'providers/ads_favorite_changes_tracking_provider.dart';

class AdsService {
  final Ref ref;

  const AdsService({
    required this.ref,
  });

  Future<Either<Failure, List<Ad>>> getAll({
    int? categoryIdParameterValue,
    int? userIdParameterValue,
    AdStatusEnum? statusParameterValue,
  }) async {
    final authService = ref.read(
      authServiceProvider,
    );

    final isGuest = authService.isGuest;

    late final Either<Failure, List<Ad>> eitherResult;

    final isWithCategoryIdParameter = categoryIdParameterValue != null;
    final isWithStatusParameter = statusParameterValue != null;
    final isWithUserIdParameter = userIdParameterValue != null;

    final graphQLService = ref.read(
      graphQLServiceProvider,
    );

    await graphQLService.query(
      path: isGuest ? null : AppUrls.authorized,
      customPath: !isGuest ? null : '${AppUrls.serverUrl}/api',
      document: GraphQLAdsQueries.ads(
        allFields: true,
        categoryIdParameter: isWithCategoryIdParameter,
        statusParameter: isWithStatusParameter,
        userIdParameter: isWithUserIdParameter,
      ),
      variables: {
        if (isWithStatusParameter) 'status': statusParameterValue.key,
        if (isWithCategoryIdParameter) 'categoryId': categoryIdParameterValue,
        if (isWithUserIdParameter) 'userId': userIdParameterValue,
      },
      onSuccess: (
        Map<String, dynamic> result,
      ) async {
        final adsResponse = (result['ads'] as List).cast<Map<String, dynamic>>();

        eitherResult = Right(
          adsResponse.map(
            (
              Map<String, dynamic> adMap,
            ) {
              final ad = Ad.fromJson(
                adMap,
              );
              return ad;
            },
          ).toList(),
        );
      },
      onFailure: (
        String message,
      ) async {
        eitherResult = Left(
          Failure(
            message: message,
          ),
        );
      },
    );

    return eitherResult;
  }

  Future<Either<Failure, List<Ad>>> getAllFavorited({
    required int userId,
  }) async {
    late final Either<Failure, List<Ad>> eitherResult;

    final graphQLService = ref.read(
      graphQLServiceProvider,
    );

    await graphQLService.query(
      path: AppUrls.authorized,
      document: GraphQLAdsQueries.favoritedAds(
        allFields: true,
      ),
      variables: {
        'userId': userId,
      },
      onSuccess: (
        Map<String, dynamic> result,
      ) async {
        final favoritedAdsResponse = (result['favoritedAds'] as List).cast<Map<String, dynamic>>();

        final favoritedAds = favoritedAdsResponse.map(
          (
            Map<String, dynamic> adMap,
          ) {
            final ad = Ad.fromJson(
              adMap,
            );
            return ad;
          },
        ).toList();

        final adsFavoriteChangesTrackingNotifier = ref.read(
          adsFavoriteChangesTrackingProvider.notifier,
        );

        adsFavoriteChangesTrackingNotifier.state = {
          ...adsFavoriteChangesTrackingNotifier.state,
          for (final favoritedAd in favoritedAds) favoritedAd.id!: true,
        };

        eitherResult = Right(
          favoritedAds,
        );
      },
      onFailure: (
        String message,
      ) async {
        eitherResult = Left(
          Failure(
            message: message,
          ),
        );
      },
    );

    return eitherResult;
  }

  Future<Either<Failure, Tuple2<int?, List<Ad>>>> getAllFiltered({
    int offset = 0,
    Category? category,
    required AdTypeEnum adType,
    required AdsSortTypeEnum sortType,
    double? minPrice,
    double? maxPrice,
    int? governorateId,
    int? cityId,
    int? areaId,
    required Map<int, SelectableCategorySpecValue> selectableCategorySpecIdToValue,
    required Map<int, Set<SelectableCategorySpecValue>> multipleCategorySpecIdToValues,
    required Map<int, Tuple2<String, String>> quantitativeCategorySpecIdToMinAndMaxValues,
    String? title,
  }) async {
    // ref.updateLastSeenStatus();

    final authService = ref.read(
      authServiceProvider,
    );
    final isGuest = authService.isGuest;

    late final Either<Failure, Tuple2<int?, List<Ad>>> eitherResult;

    final graphQLService = ref.read(
      graphQLServiceProvider,
    );
    await graphQLService.query(
      path: isGuest ? null : AppUrls.authorized,
      customPath: !isGuest ? null : '${AppUrls.serverUrl}/api',
      document: GraphQLAdsQueries.filteredAds(
        allFields: true,
      ),
      variables: {
        'offset': offset,
        if (category != null && category.id != -1) 'categoryId': category.id,
        if (governorateId != null) 'governorateId': governorateId,
        if (cityId != null) 'cityId': cityId,
        if (areaId != null) 'areaId': areaId,
        if (title != null && title.isNotEmpty) 'title': title,
        'defaultFilters': AdsServiceHelper.buildDefaultFilters(
          sortType: sortType,
          adType: adType,
          minPrice: minPrice,
          maxPrice: maxPrice,
        ),
        'customFilters': AdsServiceHelper.buildCustomFilters(
          category: category,
          selectableValues: selectableCategorySpecIdToValue,
          multipleValues: multipleCategorySpecIdToValues,
          quantitativeMinAndMaxValues: quantitativeCategorySpecIdToMinAndMaxValues,
        ),
      },
      onSuccess: (
        Map<String, dynamic> result,
      ) async {
        final filteredAdsResponse = result['filteredAds'] as Map<String, dynamic>;
        final adsResponse = (filteredAdsResponse['ads'] as List).cast<Map<String, dynamic>>();

        final int? adsCount = AppJsonUtils.asInt(
          filteredAdsResponse['totalCount'],
        );

        final filteredAds = adsResponse.map(
          (
            Map<String, dynamic> adMap,
          ) {
            final ad = Ad.fromJson(
              adMap,
            );
            return ad;
          },
        ).toList();

        eitherResult = Right(
          Tuple2(
            adsCount,
            filteredAds,
          ),
        );
      },
      onFailure: (
        String message,
      ) async {
        eitherResult = Left(
          Failure(
            message: message,
          ),
        );
      },
    );

    return eitherResult;
  }

  Future<Either<Failure, bool>> createAd({
    required Ad ad,
    AdStatusEnum status = AdStatusEnum.published,
    required Map<int, SelectableCategorySpecValue> selectableCategorySpecIdToValue,
    required Map<int, Set<SelectableCategorySpecValue>> multipleCategorySpecIdToValues,
    required Map<int, String> quantitativeCategorySpecIdToValue,
  }) async {
    // ref.updateLastSeenStatus();
    late final Either<Failure, bool> eitherResult;

    final localizations = ref.read(
      appLocalizationsProvider,
    );

    bool isAnyImageAboveSize = false;
    bool isAnyWebpNull = false;
    bool isAnyMultipartFileNull = false;

    final multipartFiles = ad.images.isNullOrEmpty
        ? null
        : await Future.wait(
            ad.images!.map(
              (
                AdImage image,
              ) async {
                if (image.file == null) {
                  return null;
                }

                final webp = await AppImageVideoUtils.xFileToWebpXFileWithCompress(
                  originalFile: image.file!,
                  maxWidth: AdsConstants.webpMaxImageWidth,
                  maxHeight: AdsConstants.webpMaxImageHeight,
                );

                if (webp == null) {
                  isAnyWebpNull = true;
                  return null;
                }

                final imageSize = await webp?.length();
                if (imageSize != null) {
                  if (imageSize > (AdsConstants.maxImageSizeMegaBytes * 1024 * 1024)) {
                    isAnyImageAboveSize = true;
                  }
                }

                final multipartFile = await AppImageVideoUtils.xFileToMultipartFile(
                  xFile: webp!,
                );

                if (multipartFile == null) {
                  isAnyMultipartFileNull = true;
                }

                return multipartFile;
              },
            ),
          ).then<List<dio.MultipartFile>>(
            (
              List<dio.MultipartFile?> files,
            ) =>
                files.whereType<dio.MultipartFile>().toList(),
          );

    if (isAnyImageAboveSize) {
      eitherResult = Left(
        Failure(
          message:
              '${localizations.youUploadedAnImageThatIsAboveTheMaxSizeConstraintWhichIs} ${AdsConstants.maxImageSizeMegaBytes} ${localizations.megaBytes}',
        ),
      );

      return eitherResult;
    }

    if (isAnyWebpNull) {
      eitherResult = Left(
        Failure(
          message: localizations.someErrorHappened,
        ),
      );

      return eitherResult;
    }

    if (isAnyMultipartFileNull) {
      eitherResult = Left(
        Failure(
          message: localizations.someErrorHappened,
        ),
      );

      return eitherResult;
    }

    final authService = ref.read(
      authServiceProvider,
    );
    final token = await authService.token;
    final userId = (await authService.user)?.id ?? -1;

    final data = dio.FormData.fromMap(
      {
        'operations': jsonEncode(
          {
            'query': GraphQLAdsQueries.createAd(),
            'variables': {
              'userId': userId,
              'categoryId': ad.category!.id!,
              'type': ad.type!.key,
              'price': ad.priceText!,
              'title': ad.title!,
              'status': status.key,
              'description': ad.description!,
              'governorateId': ad.governorateId == -1 ? null : ad.governorateId,
              'cityId': ad.cityId == -1 ? null : ad.cityId,
              'areaId': ad.areaId == -1 ? null : ad.areaId,
              'files': multipartFiles.isNullOrEmpty
                  ? []
                  : List.generate(
                      multipartFiles!.length,
                      (
                        int index,
                      ) {
                        return {}; // {} or null
                      },
                    ),
              'categorySpecs': jsonEncode(
                AdsServiceHelper.buildCategorySpecs(
                  category: ad.category!,
                  selectableValues: selectableCategorySpecIdToValue,
                  multipleValues: multipleCategorySpecIdToValues,
                  quantitativeValues: quantitativeCategorySpecIdToValue,
                ),
              ),
            },
          },
        ),
        'operationName': 'createAd',
        'map': jsonEncode(
          {
            if (multipartFiles.isNotNullOrEmpty)
              for (int index = 0; index < multipartFiles!.length; index++)
                '$index': [
                  'variables.files.$index',
                ],
          },
        ),
        if (multipartFiles.isNotNullOrEmpty)
          for (int index = 0; index < multipartFiles!.length; index++) '$index': multipartFiles[index],
      },
    );

    AppPrintUtils.appPrint(data.fields);
    AppPrintUtils.appPrint(data.files);

    // ApiCaller
    final apiCaller = ref.read(
      apiCallerProvider,
    );
    await apiCaller.postFormData(
      url: AppUrls.authorized,
      token: token,
      data: data,
      onSuccess: (
        dynamic result,
      ) async {
        final data = result['data'] as Map<String, dynamic>?;
        final createAdResponse = data?['createAd'] as Map<String, dynamic>?;
        final status = createAdResponse?['status'] as String?;
        final message = createAdResponse?['message'] as String?;

        AppPrintUtils.appPrint(
          result,
        );

        if (status == 'success') {
          eitherResult = Right(
            true,
          );
        }
        if (status != 'success') {
          eitherResult = Right(
            false,
          );
        }
      },
      onError: (
        String? key,
        String message,
      ) async {
        eitherResult = Left(
          Failure(
            message: message,
          ),
        );
      },
    );

    // GraphQL
    // final graphQLService = ref.read(
    //   graphQLServiceProvider,
    // );
    // await graphQLService.mutation(
    //   path: AppUrls.authorized,
    //   document: GraphQLAdsQueries.createAd(),
    //   variables: {
    //     'userId': userId,
    //     'categoryId': ad.category!.id!,
    //     'type': ad.type!.key,
    //     'price': ad.price!,
    //     'title': ad.title!,
    //     'status': AdStatusEnum.published.key,
    //     'description': ad.description,
    //     'address': ad.address,
    //     'categorySpecs': AdsServiceHelper.buildCategorySpecs(
    //       category: ad.category!,
    //       selectableValues: selectableCategorySpecIdToValue,
    //       multipleValues: multipleCategorySpecIdToValues,
    //       quantitativeValues: quantitativeCategorySpecIdToValue,
    //     ),
    //     'images': multipartFiles,
    //   },
    //   onSuccess: (
    //     Map<String, dynamic> result,
    //   ) async {
    //     final createAdResponse = result['createAd'] as Map<String, dynamic>?;
    //     final status = createAdResponse?['status'] as String?;
    //     final message = createAdResponse?['message'] as String?;
    //
    //     if (status == 'success') {
    //       eitherResult = Right(
    //         true,
    //       );
    //     }
    //     if (status != 'success') {
    //       eitherResult = Right(
    //         false,
    //       );
    //     }
    //   },
    //   onFailure: (
    //     String message,
    //   ) async {
    //     eitherResult = Left(
    //       Failure(
    //         message: message,
    //       ),
    //     );
    //   },
    // );

    return eitherResult;
  }

  Future<Either<Failure, bool>> updateAd({
    required Ad ad,
    AdStatusEnum status = AdStatusEnum.published,
    required Map<int, SelectableCategorySpecValue> selectableCategorySpecIdToValue,
    required Map<int, Set<SelectableCategorySpecValue>> multipleCategorySpecIdToValues,
    required Map<int, String> quantitativeCategorySpecIdToValue,
  }) async {
    // ref.updateLastSeenStatus();

    late final Either<Failure, bool> eitherResult;

    final localizations = ref.read(
      appLocalizationsProvider,
    );

    bool isAnyImageAboveSize = false;
    bool isAnyWebpNull = false;
    bool isAnyMultipartFileNull = false;

    final multipartFiles = ad.images.isNullOrEmpty
        ? null
        : await Future.wait(
            ad.images!.map(
              (
                AdImage image,
              ) async {
                if (image.file == null) {
                  return null;
                }

                final webp = await AppImageVideoUtils.xFileToWebpXFileWithCompress(
                  originalFile: image.file!,
                  maxWidth: AdsConstants.webpMaxImageWidth,
                  maxHeight: AdsConstants.webpMaxImageHeight,
                );

                if (webp == null) {
                  isAnyWebpNull = true;
                  return null;
                }

                final imageSize = await webp?.length();
                if (imageSize != null) {
                  if (imageSize > (AdsConstants.maxImageSizeMegaBytes * 1024 * 1024)) {
                    isAnyImageAboveSize = true;
                  }
                }

                final multipartFile = await AppImageVideoUtils.xFileToMultipartFile(
                  xFile: webp!,
                );

                if (multipartFile == null) {
                  isAnyMultipartFileNull = true;
                }

                return multipartFile;
              },
            ),
          ).then<List<dio.MultipartFile>>(
            (
              List<dio.MultipartFile?> files,
            ) =>
                files.whereType<dio.MultipartFile>().toList(),
          );

    if (isAnyImageAboveSize) {
      eitherResult = Left(
        Failure(
          message:
              '${localizations.youUploadedAnImageThatIsAboveTheMaxSizeConstraintWhichIs} ${AdsConstants.maxImageSizeMegaBytes} ${localizations.megaBytes}',
        ),
      );

      return eitherResult;
    }

    if (isAnyWebpNull) {
      eitherResult = Left(
        Failure(
          message: localizations.someErrorHappened,
        ),
      );

      return eitherResult;
    }

    if (isAnyMultipartFileNull) {
      eitherResult = Left(
        Failure(
          message: localizations.someErrorHappened,
        ),
      );

      return eitherResult;
    }

    final base64Images = ad.images.isNullOrEmpty
        ? null
        : await Future.wait(
            ad.images!.map(
              (
                AdImage image,
              ) async {
                final webp = await AppImageVideoUtils.xFileToWebpXFileWithCompress(
                  originalFile: image.file!,
                  maxWidth: AdsConstants.webpMaxImageWidth,
                  maxHeight: AdsConstants.webpMaxImageHeight,
                );

                return await AppImageVideoUtils.xFileToBase64DataUrl(
                  file: webp!,
                );
              },
            ),
          );

    final authService = ref.read(
      authServiceProvider,
    );
    final token = await authService.token;
    final userId = (await authService.user)?.id ?? -1;

    final data = dio.FormData.fromMap(
      {
        'operations': jsonEncode(
          {
            'query': GraphQLAdsQueries.updateAd(),
            'variables': {
              'id': ad.id,
              'userId': userId,
              'categoryId': ad.category!.id!,
              'type': ad.type!.key,
              'price': ad.priceText!,
              'title': ad.title!,
              'status': status.key,
              'description': ad.description!,
              'governorateId': ad.governorateId == -1 ? null : ad.governorateId,
              'cityId': ad.cityId == -1 ? null : ad.cityId,
              'areaId': ad.areaId == -1 ? null : ad.areaId,
              'previews': jsonEncode(
                [
                  ...?base64Images,
                ],
              ),
              'files': multipartFiles.isNullOrEmpty
                  ? []
                  : List.generate(
                      multipartFiles!.length,
                      (
                        int index,
                      ) {
                        return {}; // {} or null
                      },
                    ),
              'categorySpecs': jsonEncode(
                AdsServiceHelper.buildCategorySpecs(
                  category: ad.category!,
                  selectableValues: selectableCategorySpecIdToValue,
                  multipleValues: multipleCategorySpecIdToValues,
                  quantitativeValues: quantitativeCategorySpecIdToValue,
                ),
              ),
            },
          },
        ),
        'operationName': 'updateAd',
        'map': jsonEncode(
          {
            if (multipartFiles.isNotNullOrEmpty)
              for (int index = 0; index < multipartFiles!.length; index++)
                '$index': [
                  'variables.files.$index',
                ],
          },
        ),
        if (multipartFiles.isNotNullOrEmpty)
          for (int index = 0; index < multipartFiles!.length; index++) '$index': multipartFiles[index],
      },
    );

    AppPrintUtils.appPrint(data.fields);
    AppPrintUtils.appPrint(data.files);

    // ApiCaller
    final apiCaller = ref.read(
      apiCallerProvider,
    );
    await apiCaller.postFormData(
      url: AppUrls.authorized,
      token: token,
      data: data,
      onSuccess: (
        dynamic result,
      ) async {
        final data = result['data'] as Map<String, dynamic>?;
        final updateAdResponse = data?['updateAd'] as Map<String, dynamic>?;
        final status = updateAdResponse?['status'] as String?;
        final message = updateAdResponse?['message'] as String?;

        AppPrintUtils.appPrint(
          result,
        );

        if (status == 'success') {
          eitherResult = Right(
            true,
          );
        }
        if (status != 'success') {
          eitherResult = Right(
            false,
          );
        }
      },
      onError: (
        String? key,
        String message,
      ) async {
        eitherResult = Left(
          Failure(
            message: message,
          ),
        );
      },
    );

    return eitherResult;
  }

  Future<Either<Failure, Ad>> get({
    required int idParameter,
  }) async {
    final authService = ref.read(
      authServiceProvider,
    );
    final isGuest = authService.isGuest;

    late final Either<Failure, Ad> eitherResult;

    final graphQLService = ref.read(
      graphQLServiceProvider,
    );
    await graphQLService.query(
      path: isGuest ? null : AppUrls.authorized,
      customPath: !isGuest ? null : '${AppUrls.serverUrl}/api',
      document: GraphQLAdsQueries.ad(
        allFields: true,
      ),
      variables: {
        'id': idParameter,
      },
      onSuccess: (
        Map<String, dynamic> result,
      ) async {
        final adResponse = (result['ad'] as List).cast<Map<String, dynamic>>();

        eitherResult = Right(
          Ad.fromJson(
            adResponse.first,
          ),
        );
      },
      onFailure: (
        String message,
      ) async {
        eitherResult = Left(
          Failure(
            message: message,
          ),
        );
      },
    );

    return eitherResult;
  }

  Future<Either<Failure, bool>> toggleFavorite({
    required int userId,
    required int adId,
    required bool currentIsFavorited,
  }) async {
    // ref.updateLastSeenStatus();

    late final Either<Failure, bool> eitherResult;

    final graphQLService = ref.read(
      graphQLServiceProvider,
    );
    await graphQLService.mutation(
      path: AppUrls.authorized,
      document: GraphQLAdsMutations.toggleAdAsFavorite(),
      variables: {
        'userId': userId,
        'adId': adId,
      },
      onSuccess: (
        Map<String, dynamic> result,
      ) async {
        final toggleAdAsFavoriteResponse = result['toggleAdAsFavorite'] as Map<String, dynamic>?;
        final status = toggleAdAsFavoriteResponse?['status'] as String?;
        final message = toggleAdAsFavoriteResponse?['message'] as String?;

        if (status == 'success') {
          final adsFavoriteChangesTrackingNotifier = ref.read(
            adsFavoriteChangesTrackingProvider.notifier,
          );
          adsFavoriteChangesTrackingNotifier.state = {
            ...adsFavoriteChangesTrackingNotifier.state,
            adId: !currentIsFavorited,
          };

          eitherResult = Right(
            true,
          );
        }
        if (status != 'success') {
          eitherResult = Right(
            false,
          );
        }
      },
      onFailure: (
        String message,
      ) async {
        eitherResult = Left(
          Failure(
            message: message,
          ),
        );
      },
    );

    return eitherResult;
  }

  Future<Either<Failure, bool>> toggleAdStatus({
    required Ad ad,
  }) async {
    late final Either<Failure, bool> eitherResult;

    final graphQLService = ref.read(
      graphQLServiceProvider,
    );
    await graphQLService.mutation(
      path: AppUrls.authorized,
      document: GraphQLAdsMutations.updateAdStatus(),
      variables: {
        'id': ad.id,
        'status': ad.status == AdStatusEnum.published ? AdStatusEnum.paused.key : AdStatusEnum.published.key,
      },
      onSuccess: (
        Map<String, dynamic> result,
      ) async {
        final updateAdStatusResponse = result['updateAdStatus'] as Map<String, dynamic>?;
        final status = updateAdStatusResponse?['status'] as String?;
        final message = updateAdStatusResponse?['message'] as String?;

        if (status == 'success') {
          eitherResult = Right(
            true,
          );
        }
        if (status != 'success') {
          eitherResult = Right(
            false,
          );
        }
      },
      onFailure: (
        String message,
      ) async {
        eitherResult = Left(
          Failure(
            message: message,
          ),
        );
      },
    );

    return eitherResult;
  }

  Future<Either<Failure, bool>> deleteAd({
    required Ad ad,
  }) async {
    late final Either<Failure, bool> eitherResult;

    final graphQLService = ref.read(
      graphQLServiceProvider,
    );
    await graphQLService.mutation(
      path: AppUrls.authorized,
      document: GraphQLAdsMutations.deleteAd(),
      variables: {
        'id': ad.id,
      },
      onSuccess: (
        Map<String, dynamic> result,
      ) async {
        final deleteAdResponse = result['deleteAd'] as Map<String, dynamic>?;
        final status = deleteAdResponse?['status'] as String?;
        final message = deleteAdResponse?['message'] as String?;

        if (status == 'success') {
          final adsDeleteChangesTrackingNotifier = ref.read(
            adsDeleteChangesTrackingProvider.notifier,
          );

          adsDeleteChangesTrackingNotifier.state = {
            ...adsDeleteChangesTrackingNotifier.state,
            ad.id!: true,
          };

          eitherResult = Right(
            true,
          );
        }
        if (status != 'success') {
          eitherResult = Right(
            false,
          );
        }
      },
      onFailure: (
        String message,
      ) async {
        eitherResult = Left(
          Failure(
            message: message,
          ),
        );
      },
    );

    return eitherResult;
  }

  Future<Either<Failure, bool>> updateAdViews({
    required int adId,
  }) async {
    late final Either<Failure, bool> eitherResult;

    final graphQLService = ref.read(
      graphQLServiceProvider,
    );
    await graphQLService.mutation(
      customPath: '${AppUrls.serverUrl}/api',
      document: GraphQLAdsMutations.updateAdViews(),
      variables: {
        'id': adId,
      },
      onSuccess: (
        Map<String, dynamic> result,
      ) async {
        final updateAdViewsResponse = result['updateAdViews'] as Map<String, dynamic>?;
        final status = updateAdViewsResponse?['status'] as String?;
        final message = updateAdViewsResponse?['message'] as String?;

        if (status == 'success') {
          eitherResult = Right(
            true,
          );
        }
        if (status != 'success') {
          eitherResult = Right(
            false,
          );
        }
      },
      onFailure: (
        String message,
      ) async {
        eitherResult = Left(
          Failure(
            message: message,
          ),
        );
      },
    );

    return eitherResult;
  }

  Future<Either<Failure, bool>> createAdBoost({
    required int adId,
    required String type,
  }) async {
    late final Either<Failure, bool> eitherResult;

    final graphQLService = ref.read(
      graphQLServiceProvider,
    );
    await graphQLService.mutation(
      path: AppUrls.authorized,
      document: GraphQLAdsMutations.createAdBoost(),
      variables: {
        'adId': adId,
        'type': type,
      },
      onSuccess: (
        Map<String, dynamic> result,
      ) async {
        final createAdBoostResponse = result['createAdBoost'] as Map<String, dynamic>?;
        final status = createAdBoostResponse?['status'] as String?;
        final message = createAdBoostResponse?['message'] as String?;

        if (status == 'success') {
          eitherResult = Right(
            true,
          );
        }
        if (status != 'success') {
          eitherResult = Right(
            false,
          );
        }
      },
      onFailure: (
        String message,
      ) async {
        eitherResult = Left(
          Failure(
            message: message,
          ),
        );
      },
    );

    return eitherResult;
  }

  Future<Either<Failure, List<List<Ad>>>> getHomeAds() async {
    final authService = ref.read(
      authServiceProvider,
    );

    final isGuest = authService.isGuest;

    late final Either<Failure, List<List<Ad>>> eitherResult;

    final graphQLService = ref.read(
      graphQLServiceProvider,
    );

    await graphQLService.query(
      path: isGuest ? null : AppUrls.authorized,
      customPath: !isGuest ? null : '${AppUrls.serverUrl}/api',
      document: GraphQLAdsQueries.homeAds(
        allFields: true,
      ),
      variables: {},
      onSuccess: (
        Map<String, dynamic> result,
      ) async {
        final homeAdsResponse = (result['homeAds'] as List).cast<List>();

        final homeAds = homeAdsResponse.map(
          (
            List adsList,
          ) {
            return adsList
                .map(
                  (
                    dynamic adMap,
                  ) {
                    if (adMap is Map<String, dynamic>) {
                      final ad = Ad.fromJson(
                        adMap,
                      );
                      return ad;
                    }
                    return null;
                  },
                )
                .whereType<Ad>()
                .toList();
          },
        ).toList();

        eitherResult = Right(
          homeAds,
        );
      },
      onFailure: (
        String message,
      ) async {
        eitherResult = Left(
          Failure(
            message: message,
          ),
        );
      },
    );

    return eitherResult;
  }
}
