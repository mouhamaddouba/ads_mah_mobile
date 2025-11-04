final class AdValidationUtils {
  const AdValidationUtils._();

  static bool isTitleValid({
    required String title,
  }) =>
      title.isNotEmpty && title.length > 3;
}