import 'package:hooks_riverpod/hooks_riverpod.dart';

final adsIsShowOnlyFavoritedProvider = Provider.autoDispose<bool>(
  (ref) => false,
);