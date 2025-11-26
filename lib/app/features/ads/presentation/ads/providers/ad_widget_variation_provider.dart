import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../core/values/enums/ad_widget_variation_enum.dart';

final adWidgetVariationProvider = Provider.autoDispose<AdWidgetVariationEnum>(
  (ref) => AdWidgetVariationEnum.horizontal,
);