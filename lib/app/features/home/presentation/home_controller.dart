import 'package:ads_mah_mobile/app/core/data/data_state.dart';
import 'package:ads_mah_mobile/app/core/error/failures.dart';
import 'package:ads_mah_mobile/app/features/@application/category_types/domain/entities/category_type.dart';
import 'package:ads_mah_mobile/app/features/@application/category_types/providers/category_types_get_all_use_case_provider.dart';
import 'package:ads_mah_mobile/app/features/home/presentation/ui/home_ui_state.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../../@application/categories/domain/entities/category.dart';
import '../../@application/category_types/domain/use_cases/category_types_get_all_use_case.dart' as get_all_use_case;
import '../../auth/providers/auth_service_provider.dart';

class HomeController extends AutoDisposeNotifier<HomeUiState> {
  @override
  HomeUiState build() {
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

  HomeUiState _onInit() => HomeUiState.defaultObj();

  void _onDispose() {}

  void _onResume() {}

  void _onCancel() {}

  void afterViewReady({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    final authService = ref.read(
      authServiceProvider,
    );
    final isGuest = await authService.isGuest;

    state = state.copyWith(
      isGuest: isGuest,
    );

    getAllCategoryTypes(
      onFailure: onFailure,
    );
  }

  void getAllCategoryTypes({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    state = state.copyWith(
      isLoadingCategoryType: true,
    );

    final categoryTypesGetAllUseCase = ref.read(
      categoryTypesGetAllUseCaseProvider,
    );

    final result = await categoryTypesGetAllUseCase.call(
      get_all_use_case.Params(
        pageSize: state.paging.pageSize,
        pageNumber: state.paging.pageNumber,
        withPaging: state.paging.withPaging,
        search: state.search,
        isPrimary: true,
      ),
    );

    result.fold(
      (Failure failure) async {
        state = state.copyWith(
          categoryTypes: [],
          isLoadingCategoryType: false,
        );

        await onFailure(
          failure.message,
          DialogTypeEnum.error,
        );
      },
      (DataState<List<CategoryType>> dataState) async {
        if (dataState.failure != null) {
          await onFailure(
            dataState.failure?.message ?? '',
            DialogTypeEnum.warning,
          );
        }

        if (dataState is DoneState) {
          state = state.copyWith(
            categoryTypes: dataState.data,
            isLoadingCategoryType: false,
          );
        }
      },
    );
  }

  void updateCategories({
    required List<Category> value,
  }) {
    if (value.isEmpty) {
      return;
    }

    state = state.copyWith(
      categories: value,
    );
  }

  ///endregion Lifecycle

  ///region Events

  ///endregion Events

  ///region Private functions

  ///endregion Private functions
}
