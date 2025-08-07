abstract class BaseDomain {
  String id;
  DateTime createdAt;
  DateTime? updatedAt;
  DateTime? deletedAt;
  String? createdById;
  String? updatedById;
  String? deletedById;
  bool isVisible;
  int displayOrder;

  BaseDomain({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    required this.deletedAt,
    required this.createdById,
    required this.updatedById,
    required this.deletedById,
    required this.isVisible,
    required this.displayOrder,
  });
}
