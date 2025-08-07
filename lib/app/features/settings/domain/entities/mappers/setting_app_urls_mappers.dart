import 'package:ads_mah_mobile/app/features/settings/data/models/remote/settings_app_url_dto.dart';

import '../setting_app_urls.dart';

extension SettingsAppUrlsResponseDtoExtensions on SettingsAppUrlsDto {
  SettingAppUrls get toDomain => SettingAppUrls(
        telegram: telegram,
        whatsApp: whatsApp,
        googlePlay: googlePlay,
        appStore: appStore,
      );
}
