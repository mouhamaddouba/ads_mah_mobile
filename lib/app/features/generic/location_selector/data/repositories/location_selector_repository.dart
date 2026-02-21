import 'package:flutter/foundation.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_urls.dart';
import 'package:ads_mah_mobile/app/features/generic/location_selector/domain/entities/location_models.dart';
import 'package:ads_mah_mobile/app/graph_ql/graph_ql_service.dart';
import 'package:ads_mah_mobile/app/graph_ql/locations/graph_ql_locations_queries.dart';
import 'package:dartz/dartz.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class LocationSelectorRepository {
  final Ref ref;

  LocationSelectorRepository({
    required this.ref,
  });

  Future<Either<Failure, List<LocationGovernorate>>> fetchGovernorates() async {
    final graphQLService = GraphQLService.getInstance(
      ref: ref,
    );

    List<LocationGovernorate>? governorates;
    Failure? failure;

    await graphQLService.query(
      customPath: '${AppUrls.serverUrl}/api',
      document: GraphQLLocationsQueries.fetchGovernorates(),
      onSuccess: (
        Map<String, dynamic> result,
      ) async {
        try {
          final List<dynamic> data = result['governorates'] ?? [];
          governorates = data
              .map(
                (e) => LocationGovernorate.fromJson(e),
              )
              .toList();
        } catch (e) {
          debugPrint(e.toString());
          failure = Failure(
            message: 'Parsing error: $e',
          );
        }
      },
      onFailure: (
        String message,
      ) async {
        failure = Failure(
          message: message,
        );
      },
    );

    if (failure != null) {
      return Left(
        failure!,
      );
    }

    return Right(
      governorates ?? [],
    );
  }
}
