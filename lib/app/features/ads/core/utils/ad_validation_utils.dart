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

  static bool isPriceValid({
    required String? price,
  }) {
    if (price == null) {
      return false;
    }

    final parsedPrice = double.tryParse(
      price,
    );

    return parsedPrice != null && parsedPrice > 0;
  }
}