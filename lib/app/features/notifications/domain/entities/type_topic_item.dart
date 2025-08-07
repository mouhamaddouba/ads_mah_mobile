import '../../core/constants/enums/notification_types_enum.dart';

class TypeTopicItem {
  final NotificationsTypeTopicEnum typeTopicEnum;
  final String titleTranslated;

  TypeTopicItem({
    required this.typeTopicEnum,
    required this.titleTranslated,
  });
}
