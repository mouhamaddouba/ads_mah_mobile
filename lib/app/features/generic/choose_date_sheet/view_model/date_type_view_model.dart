import '../core/enum/date_types_enum.dart';

class DateTypeViewModel {
  final AppDatesEnum data;
  final bool isSelected;

  DateTypeViewModel({
    required this.data,
    required this.isSelected,
  });

  DateTypeViewModel copyWith({
    AppDatesEnum? data,
    bool? isSelected,
  }) =>
      DateTypeViewModel(
        data: data ?? this.data,
        isSelected: isSelected ?? this.isSelected,
      );
}
