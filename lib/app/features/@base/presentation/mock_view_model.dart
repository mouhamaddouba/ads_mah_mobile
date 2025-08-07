abstract class MockViewModel<T> {
  T createDefaultObj();

  List<T> get mockData => List.generate(
        10,
        (_) => createDefaultObj(),
      );
}
