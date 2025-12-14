import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:ads_mah_mobile/app/features/@base/presentation/mock_view_model.dart';

import '../../../domain/entities/notification.dart';

class NotificationViewModel extends MockViewModel<NotificationViewModel> {
  final Notification data;

  NotificationViewModel({
    required this.data,
  });

  @override
  NotificationViewModel createDefaultObj() => NotificationViewModel.defaultObj();

  factory NotificationViewModel.defaultObj() => NotificationViewModel(
        data: Notification.defaultObj().copyWith(
          title: AppConstants.defaultShortString,
          description: AppConstants.defaultLongString,
          // content: AppConstants.defaultLongString,
          // type: AppConstants.defaultShortString,
        ),
      );
}