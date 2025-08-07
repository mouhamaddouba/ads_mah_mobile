enum OrderByEnum {
  createdAt(
    key: 'CreatedAt',
  ),
  status(
    key: 'Status',
  ),
  ;

  final String key;

  const OrderByEnum({
    required this.key,
  });
}
