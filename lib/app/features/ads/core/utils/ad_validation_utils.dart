final class AdValidationUtils {
  const AdValidationUtils._();

  static bool isTitleValid({
    required String title,
  }) =>
      title.isNotEmpty && title.length > 3;

  static bool isDescriptionValid({
    required String description,
  }) =>
      description.isNotEmpty && description.length > 3;

  static bool isPriceValid({
    required String price,
  }) {
    final priceValue = double.tryParse(
      price,
    );
    if (priceValue == null) {
      return false;
    }
    return priceValue > 0;
  }
}