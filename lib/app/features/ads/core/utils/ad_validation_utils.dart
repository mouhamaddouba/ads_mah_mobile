final class AdValidationUtils {
  const AdValidationUtils._();

  static bool isTitleValid({
    required String? title,
  }) {
    if (title == null) {
      return false;
    }

    return title.isNotEmpty && title.length > 3;
  }

  static bool isDescriptionValid({
    required String? description,
  }) =>
      description != null && description.isNotEmpty && description.length > 3;

  static bool isQuantitativeValueValid({
    required String? value,
  }) {
    if (value == null) {
      return false;
    }

    final parsedValue = double.tryParse(
      value,
    );

    return parsedValue != null && parsedValue > 0;
  }
}