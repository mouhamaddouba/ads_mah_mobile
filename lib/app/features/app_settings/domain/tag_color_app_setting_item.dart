class TagColorAppSettingItem {
  final String prefix;
  final String key;
  final String color;

  TagColorAppSettingItem({
    required this.prefix,
    required this.key,
    required this.color,
  });

  factory TagColorAppSettingItem.defaultObj() => TagColorAppSettingItem(
        prefix: '',
        key: '',
        color: '',
      );

  TagColorAppSettingItem copyWith({
    String? prefix,
    String? key,
    String? color,
  }) =>
      TagColorAppSettingItem(
        prefix: prefix ?? this.prefix,
        key: key ?? this.key,
        color: color ?? this.color,
      );

  factory TagColorAppSettingItem.fromJson(
    Map<String, dynamic> json,
  ) =>
      TagColorAppSettingItem(
        prefix: json['prefix'],
        key: json['key'],
        color: json['color'],
      );

  Map<String, dynamic> toJson() => {
        'prefix': prefix,
        'key': key,
        'color': color,
      };
}
