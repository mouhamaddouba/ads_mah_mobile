import 'package:ads_mah_mobile/app/core/network_response/network_response.dart';
import '../view_models/review_view_model.dart';

class ReviewsUiState {
  final bool isLoading;
  final bool isPaging;
  final Paging paging;
  final List<ReviewViewModel> viewModels;
  final String title;
  final String type;
  final String? orderId;
  final String? storeId;
  final String? productId;
  final String? productVariationId;
  final String? deliveryUserId;
  final bool onlyMine;

  ReviewsUiState({
    required this.isLoading,
    required this.isPaging,
    required this.paging,
    required this.viewModels,
    required this.title,
    required this.type,
    required this.orderId,
    required this.storeId,
    required this.productId,
    required this.productVariationId,
    required this.deliveryUserId,
    required this.onlyMine,
  });

  ReviewsUiState.defaultObj()
      : this(
          isLoading: false,
          isPaging: false,
          paging: Paging.defaultObj().copyWith(
            pageSize: 10,
          ),
          viewModels: ReviewViewModel.defaultObj().mockData,
          title: '',
          type: '',
          orderId: null,
          storeId: null,
          productId: null,
          productVariationId: null,
          deliveryUserId: null,
    onlyMine: false,
        );

  ReviewsUiState copyWith({
    bool? isLoading,
    bool? isPaging,
    Paging? paging,
    List<ReviewViewModel>? viewModels,
    String? title,
    String? type,
    String? orderId,
    String? storeId,
    String? productId,
    String? productVariationId,
    String? deliveryUserId,
    bool? onlyMine,
  }) =>
      ReviewsUiState(
        isLoading: isLoading ?? this.isLoading,
        isPaging: isPaging ?? this.isPaging,
        paging: paging ?? this.paging,
        viewModels: viewModels ?? this.viewModels,
        title: title ?? this.title,
        type: type ?? this.type,
        orderId: orderId ?? this.orderId,
        storeId: storeId ?? this.storeId,
        productId: productId ?? this.productId,
        productVariationId: productVariationId ?? this.productVariationId,
        deliveryUserId: deliveryUserId ?? this.deliveryUserId,
        onlyMine: onlyMine ?? this.onlyMine,
      );
}
