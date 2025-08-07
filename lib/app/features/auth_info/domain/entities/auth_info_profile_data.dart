import './auth_info_user_data.dart';
import 'auth_info_device_data.dart';

class AuthInfoProfileData {
  final AuthInfoUserData user;
  final AuthInfoDeviceData? device;

  AuthInfoProfileData({
    required this.user,
    required this.device,
  });

  factory AuthInfoProfileData.fromJson(
    Map<String, dynamic> json,
  ) =>
      AuthInfoProfileData(
        user: AuthInfoUserData.fromJson(
          json['user'],
        ),
        device: json['device'] == null
            ? null
            : AuthInfoDeviceData.fromJson(
                json['device'],
              ),
      );

  Map<String, dynamic> toJson() => <String, dynamic>{
        'user': user.toJson(),
        'device': device?.toJson(),
      };

  AuthInfoProfileData copyWith({
    AuthInfoUserData? user,
    AuthInfoDeviceData? device,
  }) =>
      AuthInfoProfileData(
        user: user ?? this.user,
        device: device ?? this.device,
      );
}
