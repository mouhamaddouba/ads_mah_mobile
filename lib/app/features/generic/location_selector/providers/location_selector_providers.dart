import 'package:ads_mah_mobile/app/features/generic/location_selector/data/repositories/location_selector_repository.dart';
import 'package:ads_mah_mobile/app/features/generic/location_selector/domain/entities/location_models.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

final locationSelectorRepositoryProvider = Provider<LocationSelectorRepository>(
  (ref) {
    return LocationSelectorRepository(
      ref: ref,
    );
  },
);

final locationListProvider = FutureProvider.autoDispose<List<LocationGovernorate>>(
  (ref) async {
    final repository = ref.read(
      locationSelectorRepositoryProvider,
    );
    final result = await repository.fetchGovernorates();
    return result.fold(
      (failure) => throw Exception(failure.message),
      (data) => data,
    );
  },
);
