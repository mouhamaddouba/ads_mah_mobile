final class AdValidationUtils {
  const AdValidationUtils._();

  static bool isTitleValid({
    required String? title,
  }) {
    if (title == null) {
      return false;
    }

    return title.trim().isNotEmpty;
  }

  static bool isDescriptionValid({
    required String? description,
  }) =>
      description != null && description.trim().isNotEmpty;

  static bool isQuantitativeValueValid({
    required String? value,
  }) {
    if (value == null) {
      return false;
    }

    final parsedValue = int.tryParse(
      value,
    );

    return parsedValue != null && parsedValue > 0;
  }
}
