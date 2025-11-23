enum AdDetailsComplaintStepEnum {
  step01(
    order: 1,
  ),
  step02(
    order: 2,
  ),
  step03(
    order: 3,
  ),
  ;

  final int order;

  const AdDetailsComplaintStepEnum({
    required this.order,
  });
}