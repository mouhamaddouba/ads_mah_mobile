import 'package:hooks_riverpod/hooks_riverpod.dart';

final adWidgetIsVerticalProvider = Provider.autoDispose<bool>(
  (ref) => false,
);