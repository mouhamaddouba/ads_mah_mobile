import '../../../domain/entities/user.dart';

class UserViewModel {
  final User data;
  final bool isSelected;

  UserViewModel({
    required this.data,
    required this.isSelected,
  });

  UserViewModel copyWith({
    User? data,
    bool? isSelected,
  }) =>
      UserViewModel(
        data: data ?? this.data,
        isSelected: isSelected ?? this.isSelected,
      );
}
