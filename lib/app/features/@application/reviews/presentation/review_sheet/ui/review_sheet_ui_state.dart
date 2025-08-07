import 'package:ads_mah_mobile/app/features/medias/domain/entities/media.dart';

class ReviewSheetUiState {
  final bool isLoading;
  final String type;
  final double rating;
  final String? comment;
  final String orderId;
  final String? storeId;
  final String? productId;
  final String? productVariationId;
  final String? deliveryUserId;
  final String? name;
  final Media? image;

  ReviewSheetUiState({
    required this.isLoading,
    required this.type,
    required this.rating,
    required this.comment,
    required this.orderId,
    required this.storeId,
    required this.productId,
    required this.productVariationId,
    required this.deliveryUserId,
    required this.name,
    required this.image,
  });

  ReviewSheetUiState.defaultObj()
      : this(
          isLoading: false,
          type: '',
          rating: 0.0,
          comment: null,
          orderId: '',
          storeId: null,
          productId: null,
          productVariationId: null,
          deliveryUserId: null,
          name: null,
          image: null,
        );

  ReviewSheetUiState copyWith({
    bool? isLoading,
    String? type,
    double? rating,
    String? comment,
    String? orderId,
    String? storeId,
    String? productId,
    String? productVariationId,
    String? deliveryUserId,
    String? name,
    Media? image,
  }) =>
      ReviewSheetUiState(
        isLoading: isLoading ?? this.isLoading,
        type: type ?? this.type,
        rating: rating ?? this.rating,
        comment: comment ?? this.comment,
        orderId: orderId ?? this.orderId,
        storeId: storeId ?? this.storeId,
        productId: productId ?? this.productId,
        productVariationId: productVariationId ?? this.productVariationId,
        deliveryUserId: deliveryUserId ?? this.deliveryUserId,
        name: name ?? this.name,
        image: image ?? this.image,
      );
}
