import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/use_case/use_case.dart';

import '../entities/setting_general.dart';
import '../repositories/settings_repository.dart';

class SettingsGeneralUseCase extends UseCase<DataState<SettingGeneral>, Params> {
  final SettingsRepository _repository;

  SettingsGeneralUseCase({
    required SettingsRepository repository,
  }) : _repository = repository;

  @override
  Future<Either<Failure, DataState<SettingGeneral>>> call(
    Params params,
  ) {
    return _repository.general();
  }
}

class Params {
  Params();
}
