import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_urls.dart';
import 'package:ads_mah_mobile/app/features/auth/providers/auth_service_provider.dart';
import 'package:ads_mah_mobile/app/features/categories/domain/entities/category.dart';
import 'package:ads_mah_mobile/app/features/categories/domain/entities/selectable_category_spec_value.dart';
import 'package:ads_mah_mobile/app/graph_ql/ads/graph_ql_ads_mutations.dart';
import 'package:ads_mah_mobile/app/graph_ql/graph_ql_service_provider.dart';
import 'package:dartz/dartz.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../graph_ql/ads/graph_ql_ads_queries.dart';
import 'ads_service_helper.dart';
import 'core/values/enums/ad_status_enum.dart';
import 'core/values/enums/ad_type_enum.dart';
import 'core/values/enums/ads_sort_type_enum.dart';
import 'domain/entities/ad.dart';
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
        if (isWithCategoryIdParameter) 'categoryId': categoryIdParameterValue,
        if (isWithStatusParameter) 'status': statusParameterValue.key,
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
    required Map<int, SelectableCategorySpecValue> selectableCategorySpecIdToValue,
    required Map<int, Set<SelectableCategorySpecValue>> multipleCategorySpecIdToValues,
    required Map<int, Tuple2<String, String>> quantitativeCategorySpecIdToMinAndMaxValues,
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

        int? adsCount = int.tryParse(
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
    required Map<int, SelectableCategorySpecValue> selectableCategorySpecIdToValue,
    required Map<int, Set<SelectableCategorySpecValue>> multipleCategorySpecIdToValues,
    required Map<int, String> quantitativeCategorySpecIdToValue,
  }) async {
    // ref.updateLastSeenStatus();

    late final Either<Failure, bool> eitherResult;

    final authService = ref.read(
      authServiceProvider,
    );
    final userId = (await authService.user)?.id ?? -1;

    final graphQLService = ref.read(
      graphQLServiceProvider,
    );
    await graphQLService.mutation(
      path: AppUrls.authorized,
      document: GraphQLAdsQueries.createAd(),
      variables: {
        'userId': userId,
        'categoryId': ad.category!.id!,
        'type': ad.type!.key,
        'price': ad.price!,
        'title': ad.title!,
        'status': AdStatusEnum.published.key,
        'description': ad.description,
        'location': ad.location,
        'categorySpecs': AdsServiceHelper.buildCategorySpecs(
          category: ad.category!,
          selectableValues: selectableCategorySpecIdToValue,
          multipleValues: multipleCategorySpecIdToValues,
          quantitativeValues: quantitativeCategorySpecIdToValue,
        ),
        'images': null,
      },
      onSuccess: (
        Map<String, dynamic> result,
      ) async {
        final createAdResponse = result['createAd'] as Map<String, dynamic>?;
        final status = createAdResponse?['status'] as String?;
        final message = createAdResponse?['message'] as String?;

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
        'status':
            ad.status == AdStatusEnum.published ? AdStatusEnum.paused.key : AdStatusEnum.published.key,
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

    final authService = ref.read(
      authServiceProvider,
    );
    final userId = (await authService.user)?.id ?? -1;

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
}