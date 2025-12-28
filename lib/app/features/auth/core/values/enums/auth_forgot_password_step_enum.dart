enum AuthForgotPasswordStepEnum {
  step01(
    key: 'step01',
    displayOrder: 1,
  ),
  step02(
    key: 'step02',
    displayOrder: 2,
  ),
  step03(
    key: 'step03',
    displayOrder: 3,
  ),
  // step04(
  //   key: 'step04',
  //   displayOrder: 4,
  // ),
  ;

  final String key;
  final int displayOrder;

  const AuthForgotPasswordStepEnum({
    required this.key,
    required this.displayOrder,
  });
}