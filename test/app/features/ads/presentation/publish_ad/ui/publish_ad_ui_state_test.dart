import 'package:ads_mah_mobile/app/features/ads/presentation/publish_ad/ui/publish_ad_ui_state.dart';
import 'package:ads_mah_mobile/app/features/categories/domain/entities/category.dart';
import 'package:ads_mah_mobile/app/features/categories/domain/entities/quantitative_category_spec.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group(
    'PublishAdUiState validation tests',
    () {
      test(
        'areRequiredCategorySpecsValid returns true when no specs are required',
        () {
          // Arrange
          final category = Category(
            id: 1,
            title: 'Category 1',
            specs: [],
            hierarchyRank: 1,
          );

          final state = PublishAdUiState.defaultObj().copyWith(
            selectedCategoryLevelToCategory: {1: category},
          );

          // Act
          final isValid = state.areRequiredCategorySpecsValid;

          // Assert
          expect(isValid, true);
        },
      );

      test(
        'areRequiredCategorySpecsValid returns false when required quantitative spec is missing',
        () {
          // Arrange
          final spec = QuantitativeCategorySpec(
            id: 1,
            title: 'Spec 1',
            isRequired: true,
          );
          final category = Category(
            id: 1,
            title: 'Category 1',
            specs: [spec],
            hierarchyRank: 1,
          );

          final state = PublishAdUiState.defaultObj().copyWith(
            selectedCategoryLevelToCategory: {1: category},
            quantitativeCategorySpecIdToValue: {},
          );

          // Act
          final isValid = state.areRequiredCategorySpecsValid;

          // Assert
          expect(isValid, false);
        },
      );

      test(
        'areRequiredCategorySpecsValid returns false when required quantitative spec value is invalid (below min)',
        () {
          // Arrange
          final spec = QuantitativeCategorySpec(
            id: 1,
            title: 'Spec 1',
            isRequired: true,
            minValueConstraint: 10,
            maxValueConstraint: 20,
          );
          final category = Category(
            id: 1,
            title: 'Category 1',
            specs: [spec],
            hierarchyRank: 1,
          );

          final state = PublishAdUiState.defaultObj().copyWith(
            selectedCategoryLevelToCategory: {1: category},
            quantitativeCategorySpecIdToValue: {1: '5'},
          );

          // Act
          final isValid = state.areRequiredCategorySpecsValid;

          // Assert
          expect(state.isQuantitativeValueValid(spec: spec), false);
          expect(isValid, false);
        },
      );

      test(
        'areRequiredCategorySpecsValid returns false when required quantitative spec value is invalid (above max)',
        () {
          // Arrange
          final spec = QuantitativeCategorySpec(
            id: 1,
            title: 'Spec 1',
            isRequired: true,
            minValueConstraint: 10,
            maxValueConstraint: 20,
          );
          final category = Category(
            id: 1,
            title: 'Category 1',
            specs: [spec],
            hierarchyRank: 1,
          );

          final state = PublishAdUiState.defaultObj().copyWith(
            selectedCategoryLevelToCategory: {1: category},
            quantitativeCategorySpecIdToValue: {1: '25'},
          );

          // Act
          final isValid = state.areRequiredCategorySpecsValid;

          // Assert
          expect(state.isQuantitativeValueValid(spec: spec), false);
          expect(isValid, false);
        },
      );

      test(
        'areRequiredCategorySpecsValid returns true when required quantitative spec value is valid',
        () {
          // Arrange
          final spec = QuantitativeCategorySpec(
            id: 1,
            title: 'Spec 1',
            isRequired: true,
            minValueConstraint: 10,
            maxValueConstraint: 20,
          );
          final category = Category(
            id: 1,
            title: 'Category 1',
            specs: [spec],
            hierarchyRank: 1,
          );

          final state = PublishAdUiState.defaultObj().copyWith(
            selectedCategoryLevelToCategory: {1: category},
            quantitativeCategorySpecIdToValue: {1: '15'},
          );

          // Act
          final isValid = state.areRequiredCategorySpecsValid;

          // Assert
          expect(isValid, true);
        },
      );
    },
  );
}
