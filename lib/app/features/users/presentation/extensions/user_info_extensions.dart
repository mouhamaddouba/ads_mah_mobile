import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:ads_mah_mobile/app/core/utils/app_format_utils.dart';
import 'package:ads_mah_mobile/app/features/users/domain/entities/user_info.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

extension UserInfoExtensions on UserInfo {
  String? lastSeenSince({
    required WidgetRef ref,
  }) {
    if (lastSeenAt.isNullOrEmpty) {
      return null;
    }

    final dateTime = DateTime.parse(
      lastSeenAt!.replaceFirst(
        ' ',
        'T',
      ),
    );

    return AppFormatUtils.timeAgo(
      ref: ref,
      dateTime: dateTime,
    );
  }
}
