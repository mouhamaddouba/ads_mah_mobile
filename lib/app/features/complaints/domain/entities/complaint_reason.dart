class ComplaintReason {
  final int? id;
  final ComplaintReason? parent;
  final String? title;
  final String? description;
  final List<ComplaintReason>? children;

  static const chooseObjId = -2;

  const ComplaintReason({
    this.id,
    this.parent,
    this.title,
    this.description,
    this.children,
  });

  const ComplaintReason.defaultObj()
      : this(
          id: -1,
          parent: null,
          title: '',
          description: '',
          children: const [],
        );

  factory ComplaintReason.chooseObj({
    required String title,
  }) =>
      ComplaintReason(
        id: chooseObjId,
        title: title,
      );

  factory ComplaintReason.fromJson(
    Map<String, dynamic> json,
  ) {
    final parent = () {
      if ((json['parentReasonId'] as int?) != null) {
        return ComplaintReason(
          id: json['parentReasonId'] as int,
        );
      }
    }();

    final childrenMaps = (json['descendantReasons'] as List?)?.cast<Map<String, dynamic>>();
    List<ComplaintReason>? children;
    if (childrenMaps != null && childrenMaps.isNotEmpty) {
      children = childrenMaps.map(
        (
          Map<String, dynamic> childMap,
        ) {
          final child = ComplaintReason.fromJson(
            childMap,
          );
          return child;
        },
      ).toList();
    }

    return ComplaintReason(
      id: json['id'] as int?,
      parent: parent,
      title: json['title'] as String?,
      description: json['description'] as String?,
      children: children,
    );
  }

  ComplaintReason copyWith({
    int? id,
    ComplaintReason? parent,
    String? title,
    String? description,
    List<ComplaintReason>? children,
  }) {
    return ComplaintReason(
      id: id ?? this.id,
      parent: parent ?? this.parent,
      title: title ?? this.title,
      description: description ?? this.description,
      children: children ?? this.children,
    );
  }

  @override
  String toString() {
    return 'ComplaintReason( id: $id title: $title )';
  }
}