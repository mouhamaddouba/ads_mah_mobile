import 'package:ads_mah_mobile/app/features/ads/core/utils/ad_validation_utils.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group(
    'AdValidationUtils tests',
    () {
      group(
        'isTitleValid',
        () {
          test(
            'returns false when title is null',
            () {
              expect(AdValidationUtils.isTitleValid(title: null), false);
            },
          );
          test(
            'returns false when title is empty',
            () {
              expect(AdValidationUtils.isTitleValid(title: ''), false);
            },
          );
          test(
            'returns false when title is only whitespace',
            () {
              expect(AdValidationUtils.isTitleValid(title: '   '), false);
            },
          );
          test(
            'returns true when title is valid',
            () {
              expect(AdValidationUtils.isTitleValid(title: 'Valid Title'), true);
            },
          );
        },
      );

      group(
        'isDescriptionValid',
        () {
          test(
            'returns false when description is null',
            () {
              expect(AdValidationUtils.isDescriptionValid(description: null), false);
            },
          );
          test(
            'returns false when description is empty',
            () {
              expect(AdValidationUtils.isDescriptionValid(description: ''), false);
            },
          );
          test(
            'returns false when description is only whitespace',
            () {
              expect(AdValidationUtils.isDescriptionValid(description: '   '), false);
            },
          );
          test(
            'returns true when description is valid',
            () {
              expect(AdValidationUtils.isDescriptionValid(description: 'Valid Description'), true);
            },
          );
        },
      );
    },
  );
}
