import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/utils/app_package_utils.dart';
import 'package:ads_mah_mobile/app/features/auth/core/values/enums/auth_roles_enum.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/register/routing/register_routing.dart';
import 'package:ads_mah_mobile/app/features/auth/providers/auth_device_id_service_provider.dart';
import 'package:ads_mah_mobile/app/features/settings/providers/settings_service_provider.dart';
import 'package:ads_mah_mobile/app/features/shared/domain/entities/info/phone_number_info.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/l10n/providers/app_localizations_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../domain/use_cases/auth_register_use_case.dart';
import '../../providers/auth_register_use_case_provider.dart';
import 'ui/register_ui_state.dart';

class RegisterController extends AutoDisposeNotifier<RegisterUiState> {
  @override
  RegisterUiState build() {
    ///region Lifecycle

    final state = _onInit();

    ref.onResume(
      () {
        _onResume();
      },
    );

    ref.onCancel(
      () {
        _onCancel();
      },
    );

    ref.onDispose(
      () {
        _onDispose();
      },
    );

    ///endregion Lifecycle

    return state;
  }

  ///region Lifecycle

  RegisterUiState _onInit() => RegisterUiState.defaultObj();

  void _onDispose() {}

  void _onResume() {}

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events

  void register({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    final registerUseCase = ref.read(
      authRegisterUseCaseProvider,
    );

    final localizations = ref.read(
      appLocalizationsProvider,
    );

    var validationMessage = '';

    if (state.nickName.isEmpty) {
      validationMessage += '${localizations.nameRequired} \n';
    }

    if (state.email.isEmpty) {
      validationMessage += '${localizations.emailRequired} \n';
    }

    if (state.phoneNumberInfo.phoneNumber.isEmpty) {
      validationMessage += '${localizations.phoneNumberRequired} \n';
    }

    if (state.password.isEmpty) {
      validationMessage += '${localizations.passwordRequired} \n';
    }

    if (validationMessage.isNotEmpty) {
      onFailure(
        validationMessage.trim(),
        DialogTypeEnum.warning,
      );

      return;
    }

    final version = await AppPackageUtils.version;

    final authDeviceIdService = ref.read(
      authDeviceIdServiceProvider,
    );

    final deviceId = const Uuid().v4();

    await authDeviceIdService.save(
      deviceId: deviceId,
    );

    state = state.copyWith(
      isLoading: true,
    );

    final result = await registerUseCase.call(
      Params(
        nickName: state.nickName,
        email: state.email,
        countryCode: state.phoneNumberInfo.countryCode,
        phoneNumber: state.phoneNumberInfo.text,
        password: state.password,
        role: state.role,
        deviceId: deviceId,
        usedAppVersion: version,
      ),
    );

    result.fold(
      (Failure failure) async {
        state = state.copyWith(
          isLoading: false,
        );

        onFailure(
          failure.message,
          DialogTypeEnum.error,
        );
      },
      (DataState<Unit> dataState) async {
        state = state.copyWith(
          isLoading: false,
        );

        final settingsService = ref.read(
          settingsServiceProvider,
        );
        final generalSettings = settingsService.general;

        if (!generalSettings.emailConfirmationRequired && !generalSettings.phoneNumberConfirmationRequired) {
          ref.toLogin(
            phoneNumber: state.phoneNumberInfo.text,
            email: state.email,
            password: state.password,
          );

          return;
        }

        ref.toConfirmAccount(
          phoneNumber: state.phoneNumberInfo.text,
          email: state.email,
          password: state.password,
        );
      },
    );
  }

  void isFullScreenEnabledPasswordVisibility() {
    state = state.copyWith(
      isPasswordShown: !state.isPasswordShown,
    );
  }

  void updatePhoneNumber({
    required PhoneNumberInfo phoneNumberInfo,
  }) {
    if (phoneNumberInfo == state.phoneNumberInfo) {
      return;
    }

    state = state.copyWith(
      phoneNumberInfo: phoneNumberInfo,
    );
  }

  void updateEmail({
    required String email,
  }) {
    if (email == state.email) {
      return;
    }

    state = state.copyWith(
      email: email,
    );
  }

  void updateNickName({
    required String nickName,
  }) {
    if (nickName == state.nickName) {
      return;
    }

    state = state.copyWith(
      nickName: nickName,
    );
  }

  void updatePassword({
    required String password,
  }) {
    if (password == state.password) {
      return;
    }

    state = state.copyWith(
      password: password,
    );
  }

  void updateRole({
    required String value,
  }) {
    if (value == state.role) {
      return;
    }

    state = state.copyWith(
      role: value,
    );
  }

  ///endregion Events

  ///region Private functions

  ///endregion Private functions
}
