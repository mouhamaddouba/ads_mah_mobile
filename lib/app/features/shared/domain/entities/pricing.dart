import 'package:ads_mah_mobile/app/features/shared/domain/entities/base_domain.dart';

class Pricing extends BaseDomain {
  final int price;
  final bool isFree;
  final bool availableWithParent;

  Pricing({
    required super.id,
    required super.createdAt,
    required super.updatedAt,
    required super.deletedAt,
    required super.createdById,
    required super.updatedById,
    required super.deletedById,
    required super.isVisible,
    required super.displayOrder,
    required this.price,
    required this.isFree,
    required this.availableWithParent,
  });

  factory Pricing.defaultObj() {
    return Pricing(
      price: 5500,
      isFree: false,
      availableWithParent: false,
      id: '',
      createdAt: DateTime.now().toUtc(),
      updatedAt: null,
      deletedAt: null,
      createdById: '',
      updatedById: '',
      deletedById: '',
      isVisible: true,
      displayOrder: 0,
    );
  }
}
