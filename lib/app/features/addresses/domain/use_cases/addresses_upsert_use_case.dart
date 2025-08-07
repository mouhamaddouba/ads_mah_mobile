import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/use_case/use_case.dart';

import '../entities/address.dart';
import '../repositories/addresses_repository.dart';

class AddressesUpsertUseCase extends UseCase<DataState<Address>, Params> {
  final AddressesRepository _repository;

  AddressesUpsertUseCase({
    required AddressesRepository repository,
  }) : _repository = repository;

  @override
  Future<Either<Failure, DataState<Address>>> call(
    Params params,
  ) {
    return _repository.upsert(
      id: params.id,
      title: params.title,
      locationLongitude: params.locationLongitude,
      locationLatitude: params.locationLatitude,
      streetName: params.streetName,
      buildingName: params.buildingName,
      floor: params.floor,
    );
  }
}

class Params {
  final String id;
  final String? title;
  final double? locationLongitude;
  final double? locationLatitude;
  final String? streetName;
  final String? buildingName;
  final String? floor;

  Params({
    required this.id,
    required this.title,
    required this.locationLongitude,
    required this.locationLatitude,
    required this.streetName,
    required this.buildingName,
    required this.floor,
  });
}
