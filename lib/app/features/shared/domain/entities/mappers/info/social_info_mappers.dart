import '../../../../data/models/remote/info/social_info_dto.dart';
import '../../info/social_info.dart';

extension SocialInfoDtoExtensions on SocialInfoDto {
  SocialInfo get toDomain => SocialInfo(
        platform: platform,
        url: url,
        handel: handel,
      );
}

extension SocialInfoExtensions on SocialInfo {
  SocialInfoDto get toDto => SocialInfoDto(
        platform: platform,
        url: url,
        handel: handel,
      );
}

extension SocialInfoDtoListExtensions on List<SocialInfoDto> {
  List<SocialInfo> get toDomainList => map(
        (element) => element.toDomain,
      ).toList();
}

extension SocialInfoListExtensions on List<SocialInfo> {
  List<SocialInfoDto> get toDtoList => map(
        (element) => element.toDto,
      ).toList();
}
