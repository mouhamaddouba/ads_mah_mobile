import 'package:ads_mah_mobile/app/core/env/enums/flavor_enum.dart';
import 'package:ads_mah_mobile/app/core/env/env_configs.dart';

abstract class AppFonts {
  // dubai: Dubai, tajawal: Tajawal, din: Din, cairo: Cairo
  static const defaultFont = 'Cairo';

  static String get family {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.tarboosh) {
      return defaultFont;
    }

    return defaultFont;
  }
}