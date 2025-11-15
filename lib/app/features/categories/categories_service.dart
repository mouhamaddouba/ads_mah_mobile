import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_urls.dart';
import 'package:ads_mah_mobile/app/graph_ql/categories/graph_ql_categories_queries.dart';
import 'package:ads_mah_mobile/app/graph_ql/graph_ql_service_provider.dart';
import 'package:dartz/dartz.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'domain/entities/category.dart';

class CategoriesService {
  final Ref ref;

  const CategoriesService({
    required this.ref,
  });

  Future<Either<Failure, List<Category>>> getAll() async {
    late final Either<Failure, List<Category>> eitherResult;

    final graphQLService = ref.read(
      graphQLServiceProvider,
    );
    await graphQLService.query(
      customPath: '${AppUrls.serverUrl}/api',
      document: GraphQLCategoriesQueries.categories(
        allFields: true,
      ),
      onSuccess: (
        Map<String, dynamic> result,
      ) async {
        final categoriesResponse = (result['categories'] as List).cast<Map<String, dynamic>>();

        eitherResult = Right(
          categoriesResponse.map(
            (
              Map<String, dynamic> categoryMap,
            ) {
              final category = Category.fromJson(
                categoryMap,
              );
              return category;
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
}