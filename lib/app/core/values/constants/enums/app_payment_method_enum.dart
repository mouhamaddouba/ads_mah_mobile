enum AppPaymentMethodEnum {
  cash(
    key: 'Cash',
  ),
  bankTransfer(
    key: 'BankTransfer',
  ),
  bankDevicePOS(
    key: 'BankDevicePOS',
  );

  final String key;

  const AppPaymentMethodEnum({
    required this.key,
  });
}
