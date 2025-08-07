class BankInfoDto {
  final String bankName;
  final String accountName;
  final String accountNumber;

  BankInfoDto({
    required this.bankName,
    required this.accountName,
    required this.accountNumber,
  });

  factory BankInfoDto.fromJson(
    Map<String, dynamic> json,
  ) =>
      BankInfoDto(
        bankName: json['bankName'] ?? '',
        accountName: json['accountName'] ?? '',
        accountNumber: json['accountNumber'] ?? '',
      );

  Map<String, dynamic> toJson() => <String, dynamic>{
        'bankName': bankName,
        'accountName': accountName,
        'accountNumber': accountNumber,
      };
}
