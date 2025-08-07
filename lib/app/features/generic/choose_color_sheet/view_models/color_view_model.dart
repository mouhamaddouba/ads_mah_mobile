class ColorViewModel {
  final String data;

  ColorViewModel({
    required this.data,
  });

  ColorViewModel copyWith({
    String? data,
  }) =>
      ColorViewModel(
        data: data ?? this.data,
      );
}
