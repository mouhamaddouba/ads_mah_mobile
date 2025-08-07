class FavoritesToggleRequestDto {
  final String itemType;
  final String itemId;
  final String? notes;

  FavoritesToggleRequestDto({
    required this.itemType,
    required this.itemId,
    required this.notes,
  });

  Map<String, dynamic> toJson() => <String, dynamic>{
        'itemType': itemType,
        'itemId': itemId,
        'notes': notes,
      };
}
