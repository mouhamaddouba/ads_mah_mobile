import '../../../core/constants/enums/favorite_types_enum.dart';

class FavoriteTypesViewModel {
  final FavoriteTypesEnum data;
  final bool isSelected;

  FavoriteTypesViewModel({
    required this.data,
    required this.isSelected,
  });

  FavoriteTypesViewModel copyWith({
    FavoriteTypesEnum? data,
    bool? isSelected,
  }) =>
      FavoriteTypesViewModel(
        data: data ?? this.data,
        isSelected: isSelected ?? this.isSelected,
      );
}
