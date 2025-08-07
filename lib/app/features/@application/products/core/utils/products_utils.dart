import 'dart:core';
import 'package:collection/collection.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_urls.dart';
import 'package:ads_mah_mobile/app/features/@application/fields/core/utils/fields_utils.dart';
import 'package:ads_mah_mobile/app/features/@application/products/core/enum/product_type_enum.dart';
import '../../domain/entities/product.dart';
import '../../domain/entities/product_variations_item.dart';
import '../../presentation/product_variations/view_models/product_variations_Item_view_model.dart';
import '../../presentation/products/view_models/product_get_all_view_model.dart';
import '../../presentation/products/view_models/product_view_model.dart';

abstract class ProductsUtils {
  static ProductViewModel prepareViewModels({
    required Product product,
    required String? productVariationId,
  }) {
    final productFieldsItemViewModels = FieldsUtils.prepareViewModels(
      productFields: product.productFields ?? [],
    );

    final productVariationsItemViewModels = prepareProductVariationsItemViewModels(
      productVariations: product.productVariations ?? [],
      productVariationId: productVariationId,
    );

    final firstProductVariation = productVariationsItemViewModels.firstWhereOrNull(
          (element) => element.id == productVariationId,
        ) ??
        productVariationsItemViewModels.firstOrNull;

    final type = product.type;
    final name = product.type == ProductTypeEnum.simple.key ? product.name : firstProductVariation?.sku ?? '';

    final basePrice = product.type == ProductTypeEnum.simple.key ? product.basePrice : firstProductVariation?.price ?? 0.0;

    final priceOverride = product.type == ProductTypeEnum.simple.key ? product.priceOverride : firstProductVariation?.priceOverride ?? 0.0;

    final stockQuantity = product.type == ProductTypeEnum.simple.key ? product.stockQuantity : firstProductVariation?.stockQuantity;

    final productImages = product.attachments
        ?.map(
          (element) => element.mediaItem.url.toResourcesUploadsUrl,
        )
        .toList();

    final firstProductVariationImages = firstProductVariation?.imagesUrls ?? [];

    final imagesUrls = product.type == ProductTypeEnum.simple.key ? productImages : firstProductVariationImages;

    return ProductViewModel(
      data: product,
      type: type,
      name: name,
      imagesUrls: imagesUrls,
      basePrice: basePrice,
      stockQuantity: stockQuantity,
      priceOverride: priceOverride,
      fieldsItemViewModels: productFieldsItemViewModels,
      productVariationsItemViewModels: productVariationsItemViewModels,
    );
  }

  static List<ProductVariationsItemViewModel> prepareProductVariationsItemViewModels({
    required List<ProductVariationsItem> productVariations,
    required String? productVariationId,
  }) =>
      productVariations.mapIndexed(
        (index, element) {
          final id = element.id;
          final sku = element.sku;
          final isFree = element.isFree;
          final price = element.price;
          final priceOverride = element.priceOverride;
          final stockQuantity = element.stockQuantity;
          final productId = element.productId;
          final imagesUrls = element.productVariationAttachments
              ?.map(
                (element) => element.attachment.mediaItem.url.toResourcesUploadsUrl,
              )
              .toList();
          final isSelected = (productVariationId == null && index == 0) || (productVariationId == element.id);
          final isFavorite = element.isFavorite;
          final reviewInfo = element.reviewInfo;

          return ProductVariationsItemViewModel(
            id: id,
            sku: sku,
            isFree: isFree,
            price: price,
            priceOverride: priceOverride,
            stockQuantity: stockQuantity,
            productId: productId,
            imagesUrls: imagesUrls,
            isSelected: isSelected,
            isFavorite: isFavorite,
            reviewInfo: reviewInfo,
          );
        },
      ).toList();

  static List<ProductGetAllViewModel> prepareProductGetAllViewModels({
    required List<Product> products,
  }) {
    return products.map(
      (product) {
        final productVariationsItemViewModels = prepareProductVariationsItemViewModels(
          productVariations: product.productVariations ?? [],
          productVariationId: null,
        );
        final firstProductVariation = productVariationsItemViewModels.firstOrNull;

        final basePrice = product.type == ProductTypeEnum.simple.key ? product.basePrice : firstProductVariation?.price ?? 0.0;
        final priceOverride = product.type == ProductTypeEnum.simple.key ? product.priceOverride : firstProductVariation?.priceOverride ?? 0.0;

        final productImages = product.attachments
            ?.map(
              (element) => element.mediaItem.url.toResourcesUploadsUrl,
            )
            .toList();

        final productVariationsImages = productVariationsItemViewModels.fold<List<String>>(
          [],
          (List<String> accumulatedImages, ProductVariationsItemViewModel element) {
            accumulatedImages.addAll(
              element.imagesUrls ?? [],
            );
            return accumulatedImages;
          },
        );

        final imagesUrls = product.type == ProductTypeEnum.simple.key ? productImages : productVariationsImages;

        return ProductGetAllViewModel(
          data: product,
          basePrice: basePrice,
          priceOverride: priceOverride,
          imagesUrls: imagesUrls,
        );
      },
    ).toList();
  }
}
