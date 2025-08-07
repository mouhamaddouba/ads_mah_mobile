import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';

import '../entities/setting_general.dart';

abstract class SettingsRepository {
  Future<Either<Failure, DataState<SettingGeneral>>> general();
}
