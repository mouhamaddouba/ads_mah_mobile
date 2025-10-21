import 'package:flutter/material.dart';

enum AuthRegisterStepEnum {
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
  step04(
    key: 'step04',
    displayOrder: 4,
  ),
  step05(
    key: 'step05',
    displayOrder: 5,
  ),
  ;

  final String key;
  final int displayOrder;

  const AuthRegisterStepEnum({
    required this.key,
    required this.displayOrder,
  });
}