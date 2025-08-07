class BankInfo {
  final String bankName;
  final String accountName;
  final String accountNumber;

  BankInfo({
    required this.bankName,
    required this.accountName,
    required this.accountNumber,
  });

  factory BankInfo.defaultObj() => BankInfo(
        bankName: '',
        accountName: '',
        accountNumber: '',
      );

  factory BankInfo.fromJson(
    Map<String, dynamic> json,
  ) =>
      BankInfo(
        bankName: json['bankName'] ?? '',
        accountName: json['accountName'] ?? '',
        accountNumber: json['accountNumber'] ?? '',
      );

  Map<String, dynamic> toJson() => <String, dynamic>{
        'bankName': bankName,
        'accountName': accountName,
        'accountNumber': accountNumber,
      };

  BankInfo copyWith({
    String? bankName,
    String? accountNumber,
    String? accountName,
  }) =>
      BankInfo(
        bankName: bankName ?? this.bankName,
        accountNumber: accountNumber ?? this.accountNumber,
        accountName: accountName ?? this.accountName,
      );
}
