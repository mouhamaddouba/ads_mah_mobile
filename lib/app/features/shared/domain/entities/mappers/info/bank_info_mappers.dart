import '../../info/bank_info.dart';
import '../../../../data/models/remote/info/bank_info_dto.dart';

extension BankInfoDtoExtensions on BankInfoDto {
  BankInfo get toDomain => BankInfo(
        bankName: bankName,
        accountName: accountName,
        accountNumber: accountNumber,
      );
}

extension BankInfoExtensions on BankInfo {
  BankInfoDto get toDto => BankInfoDto(
        bankName: bankName,
        accountName: accountName,
        accountNumber: accountNumber,
      );
}

extension ListBankInfoExtensions on List<BankInfoDto> {
  List<BankInfo> get toDomainList => map(
        (element) => element.toDomain,
      ).toList();
}
