import 'package:hooks_riverpod/hooks_riverpod.dart';

class RiverpodUtils {
  static late WidgetRef ref;

  static void setRef({
    required WidgetRef ref,
  }) {
    RiverpodUtils.ref = ref;
  }
}
