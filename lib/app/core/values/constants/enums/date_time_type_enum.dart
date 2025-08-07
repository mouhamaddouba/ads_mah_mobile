import 'package:collection/collection.dart';

enum DateTimeTypeEnum {
  dateTimeFormat01('DATETIME01', 'dd.MM.yyyy - HH:mm:ss'),
  dateTimeFormat02('DATETIME02', 'yyyy MMM dd hh:mm a'),
  dateTimeFormat03('DATETIME03', 'd/MMM yyyy - HH:mm'),
  dateTimeFormat04('DATETIME04', 'yyyy-MM-ddTHH:mm:ss'),
  dateTimeFormat05('DATETIME05', 'hh:mm a dd.MM.yyyy'),
  dateTimeFormat06('DATETIME06', 'dd/MM/yyyy hh:mm a'),
  dateFormat01('DATE01', 'dd.MM.yyyy'),
  dateFormat02('DATE02', 'yyyy MMM dd'),
  dateFormat03('DATE03', 'dd MMMM'),
  dateFormat04('DATE04', 'EEE - dd MMM'),
  dateFormat05('DATE05', 'yyyy-MM-dd'),
  dateFormat06('DATE06', 'dd/MM/yyyy'),
  dateFormat07('DATE07', 'yyyy MMMM'),
  timeFormat01('TIME01', 'HH:mm:ss'),
  timeFormat02('TIME02', 'hh:mm a'),
  timeFormat03('TIME03', 'HH:mm'),
  timeFormat04('TIME04', 'h a'),
  dayFormat04('DAY01', 'EEEE'),
  ;

  final String type;
  final String format;

  const DateTimeTypeEnum(
    this.type,
    this.format,
  );

  factory DateTimeTypeEnum.from({
    required bool date,
    required bool time,
  }) {
    DateTimeTypeEnum dateTimeType;
    if (date && time) {
      dateTimeType = dateTimeFormat01;
    } else if (time) {
      dateTimeType = timeFormat01;
    } else {
      dateTimeType = dateFormat01;
    }

    return dateTimeType;
  }

  factory DateTimeTypeEnum.fromType({
    required String type,
  }) {
    return DateTimeTypeEnum.values.firstWhereOrNull(
          (element) => element.type == type,
        ) ??
        DateTimeTypeEnum.dateTimeFormat05;
  }
}
