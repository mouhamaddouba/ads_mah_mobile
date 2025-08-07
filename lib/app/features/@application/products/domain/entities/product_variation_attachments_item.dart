import 'package:ads_mah_mobile/app/features/attachments/domain/entities/attachment.dart';

class ProductVariationAttachmentsItem {
  final String id;
  final Attachment attachment;
  final String productVariationId;

  const ProductVariationAttachmentsItem({
    required this.id,
    required this.attachment,
    required this.productVariationId,
  });

  factory ProductVariationAttachmentsItem.defaultObj() => ProductVariationAttachmentsItem(
        id: '',
        attachment: Attachment.defaultObj(),
        productVariationId: '',
      );

  ProductVariationAttachmentsItem copyWith({
    String? id,
    Attachment? attachment,
    String? productVariationId,
  }) {
    return ProductVariationAttachmentsItem(
      id: id ?? this.id,
      attachment: attachment ?? this.attachment,
      productVariationId: productVariationId ?? this.productVariationId,
    );
  }
}
