import '../auth_info_device_dto.dart';
import '../auth_info_user_dto.dart';

class AuthInfoProfileResponseDto {
  final AuthInfoUserDto user;
  final AuthInfoDeviceDto? device;

  AuthInfoProfileResponseDto({
    required this.user,
    required this.device,
  });

  factory AuthInfoProfileResponseDto.fromJson(
    Map<String, dynamic> json,
  ) =>
      AuthInfoProfileResponseDto(
        user: AuthInfoUserDto.fromJson(
          json['user'],
        ),
        device: json['device'] == null
            ? null
            : AuthInfoDeviceDto.fromJson(
                json['device'],
              ),
      );
}
