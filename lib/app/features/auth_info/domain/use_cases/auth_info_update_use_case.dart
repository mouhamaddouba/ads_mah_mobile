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
      nickName: params.nickName,
      image: params.image,
      twoFactorEnabled: params.twoFactorEnabled,
    );
  }
}

class Params {
  final String nickName;
  final Media? image;
  final bool twoFactorEnabled;

  Params({
    required this.nickName,
    required this.image,
    required this.twoFactorEnabled,
  });
}
