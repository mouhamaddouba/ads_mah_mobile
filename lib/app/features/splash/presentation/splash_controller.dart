import 'package:dartz/dartz.dart';
import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/core/local_db/hive/app_hive_adapter_enum.dart';
import 'package:ads_mah_mobile/app/features/generic/platform_initialization/domain/use_cases/platform_initialization_use_case.dart' as initialization;
import 'package:ads_mah_mobile/app/features/generic/platform_initialization/providers/platform_initialization_use_case_provider.dart';
import 'package:ads_mah_mobile/app/features/splash/presentation/routing/splash_routing.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../auth/providers/auth_next_step_service_provider.dart';
import 'ui/splash_ui_state.dart';

class SplashController extends AutoDisposeNotifier<SplashUiState> {
  @override
  SplashUiState build() {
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

  SplashUiState _onInit() => const SplashUiState.defaultObj();

  void _onDispose() {}

  void _onResume() {}

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events

  Future<void> initialize({
    required void Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    state = state.copyWith(
      isLoading: true,
    );

    // Let the ink intro of the splash finish before handing off (runs in parallel with the work)
    final intro = Future<void>.delayed(
      const Duration(
        milliseconds: 1250,
      ),
    );

    final useCase = ref.read(
      platformInitializationUseCaseProvider,
    );

    final result = await useCase.call(
      initialization.Params(
        appHiveAdapters: AppHiveAdapterEnum.all,
        userId: null,
        withRegisterAdapters: true,
      ),
    );

    result.fold(
      (Failure failure) {
        onFailure(
          failure.message,
          DialogTypeEnum.error,
        );
      },
      (DataState<Unit> dataState) async {
        // If the Storage initialized in use-case not in main.dart
        // ref.invalidate(
        //   themeModeProvider,
        // );
        // ref.invalidate(
        //   themeDataProvider,
        // );
        // ref.invalidate(
        //   localeProvider,
        // );

        // final settingsService = ref.read(
        //   settingsServiceProvider,
        // );
        // await settingsService.prepareGeneral(
        //   onFailure: (Failure failure) async {},
        //   onSuccess: () async {},
        // );

        // final addressesService = ref.read(
        //   addressesServiceProvider,
        // );
        // await addressesService.init();

        final authNextStepService = ref.read(
          authNextStepServiceProvider,
        );
        await authNextStepService.process(
          onSuccess: () async {
            await intro;
            ref.splashToDashboard();
          },
          onFailure: (Failure failure) async {
            state = state.copyWith(
              isLoading: false,
            );

            onFailure(
              failure.message,
              DialogTypeEnum.error,
            );
          },
        );
      },
    );
  }

  ///endregion Events

  ///region Private functions

  ///endregion Private functions
}