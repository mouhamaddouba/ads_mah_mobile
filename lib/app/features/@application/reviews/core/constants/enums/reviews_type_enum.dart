import 'package:collection/collection.dart';

enum ReviewsTypeEnum {
  order(
    key: 'Order',
    question: 'How was your experience with this order?',
  ),
  store(
    key: 'Store',
    question: 'How was your experience with',
  ),
  product(
    key: 'Product',
    question: 'How was the',
  ),
  productVariation(
    key: 'ProductVariation',
    question: 'How was the',
  ),
  delivery(
    key: 'Delivery',
    question: 'How was the delivery service?',)
  ;

  final String key;
  final String question;

  const ReviewsTypeEnum({
    required this.key,
    required this.question,
  });

  factory ReviewsTypeEnum.fromKey({
    required String key,
  }) =>
      ReviewsTypeEnum.values.firstWhereOrNull(
        (element) => element.key == key,
      ) ??
      ReviewsTypeEnum.order;
}
