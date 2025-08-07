import 'package:ads_mah_mobile/app/core/storage/app_storage.dart';

import '../../data/models/remote/response/metadata_response_dto.dart';

abstract class MetadataUtils {
  static Future<MetadataResponseDto> getSupport() async {
    final appStorage = AppStorage.getInstance();

    final supportInformationJsonData = await appStorage.readSecure<Map<String, dynamic>>(
      key: AppStorageKeys.support,
      defaultValue: {},
    );

    final metadataResponseDto = MetadataResponseDto.fromJson(
      supportInformationJsonData,
    );

    return metadataResponseDto;
  }
}
