extension ListExtensions<T> on List<T> {
  List<T> addItem(
    T item,
  ) {
    add(
      item,
    );

    return this;
  }

  List<T> removeItem(
    T item,
  ) {
    remove(
      item,
    );

    return this;
  }

  List<T> replaceItemByIndex(
    T newItem,
    int oldItemIndex,
  ) {
    this[oldItemIndex] = newItem;

    return this;
  }

  List<T> updateItem(
    T oldValue,
    T newValue,
  ) {
    final index = indexOf(
      oldValue,
    );

    if (index != -1) {
      this[index] = newValue;
    }

    return this;
  }

  String get joinedString => join(
        ',',
      );

  String get joinedStringWithSpace => join(
        ', ',
      );
}
