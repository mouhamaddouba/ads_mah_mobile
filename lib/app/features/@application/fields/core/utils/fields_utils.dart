import 'package:ads_mah_mobile/app/features/@application/products/domain/entities/product_fields_item.dart';

import '../../presentation/view_model/fields_Item_view_model.dart';

abstract class FieldsUtils {
  static List<FieldsItemViewModel> prepareViewModels({
    required List<ProductFieldsItem> productFields,
  }) =>
      productFields.map(
        (element) {
          final value = element.value;
          final values = element.values;
          final type = element.field.type;
          final name = element.field.name;

          return FieldsItemViewModel(
            value: value,
            values: values,
            name: name,
            type: type,
          );
        },
      ).toList();
}
