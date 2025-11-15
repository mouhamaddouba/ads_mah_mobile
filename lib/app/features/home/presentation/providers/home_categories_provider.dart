import 'package:ads_mah_mobile/app/features/categories/domain/entities/category.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

final homeCategoriesProvider = Provider.autoDispose<List<Category>>(
  (ref) => throw UnimplementedError(),
);