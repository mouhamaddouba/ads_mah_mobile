import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/use_case/use_case.dart';
import 'package:ads_mah_mobile/app/features/medias/domain/entities/media.dart';

import '../entities/auth_info_data.dart';
import '../repositories/auth_info_repository.dart';

class AuthInfoUpdateUseCase extends UseCase<DataState<AuthInfoData>, Params> {
  final AuthInfoRepository _repository;

  AuthInfoUpdateUseCase({
    required AuthInfoRepository repository,
  }) : _repository = repository;

  @override
  Future<Either<Failure, DataState<AuthInfoData>>> call(
    Params params,
  ) {
    return _repository.update(
      username: params.username,
      twoFactorEnabled: params.twoFactorEnabled,
      governorateId: params.governorateId,
      cityId: params.cityId,
      areaId: params.areaId,
    );
  }
}

class Params {
  final String username;
  final bool twoFactorEnabled;
  final int? governorateId;
  final int? cityId;
  final int? areaId;

  Params({
    required this.username,
    required this.twoFactorEnabled,
    this.governorateId,
    this.cityId,
    this.areaId,
  });
}
