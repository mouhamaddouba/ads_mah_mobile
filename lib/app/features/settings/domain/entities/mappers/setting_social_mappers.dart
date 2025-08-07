import '../../../data/models/remote/settings_social_dto.dart';
import '../setting_social.dart';

extension SocialSettingDtoExtensions on SettingsSocialDto {
  SettingSocial get toDomain => SettingSocial(
        platform: platform,
        value: value,
      );
}

extension ListSocialSettingDtoExtensions on List<SettingsSocialDto> {
  List<SettingSocial> get toDomainList => map(
        (element) => element.toDomain,
      ).toList();
}
