import 'package:ads_mah_mobile/app/features/shared/data/models/remote/date_time_options_dto.dart';

import '../date_time_options.dart';

extension DateTimeOptionsDtoExtensions on DateTimeOptionsDto {
  DateTimeOptions get toDomain => DateTimeOptions(
        minutes: minutes,
        hours: hours,
        days: days,
        months: months,
        years: years,
      );
}
