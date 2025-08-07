import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/utils/app_clipboard_utils.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:ads_mah_mobile/app/features/shared/domain/entities/info/bank_info.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_copy_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gap/gap.dart';

class AppBankInfoWidget extends HookWidget {
  final BankInfo? bankInfo;
  final bool enabled;
  final bool isNotPreview;
  final bool isVertical;
  final ValueChanged<BankInfo> onChanged;

  const AppBankInfoWidget({
    super.key,
    required this.bankInfo,
    required this.enabled,
    this.isNotPreview = true,
    this.isVertical = true,
    required this.onChanged,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    final bankInfoState = useState<BankInfo>(
      bankInfo ?? BankInfo.defaultObj(),
    );

    final bankNameController = useTextEditingController(
      text: bankInfoState.value.bankName,
    );
    final accountNameController = useTextEditingController(
      text: bankInfoState.value.accountName,
    );
    final accountNumberController = useTextEditingController(
      text: bankInfoState.value.accountNumber,
    );

    useEffect(
      () {
        void bankNameListener() {
          bankInfoState.value = bankInfoState.value.copyWith(
            bankName: bankNameController.text,
          );

          onChanged.call(
            bankInfoState.value,
          );
        }

        void accountNameListener() {
          bankInfoState.value = bankInfoState.value.copyWith(
            accountName: accountNameController.text,
          );

          onChanged.call(
            bankInfoState.value,
          );
        }

        void accountNumberListener() {
          bankInfoState.value = bankInfoState.value.copyWith(
            accountNumber: accountNumberController.text,
          );

          onChanged.call(
            bankInfoState.value,
          );
        }

        bankNameController.addListener(
          bankNameListener,
        );
        accountNameController.addListener(
          accountNameListener,
        );
        accountNumberController.addListener(
          accountNumberListener,
        );

        return () {
          bankNameController.removeListener(
            bankNameListener,
          );
          accountNameController.removeListener(
            accountNameListener,
          );
          accountNumberController.removeListener(
            accountNumberListener,
          );
        };
      },
      [
        bankNameController,
        accountNameController,
        accountNumberController,
      ],
    );

    final List<Widget> texts = [
      // Bank name
      AppLabelValueWidget(
        isVertical: isVertical,
        label: context.localization.bankName,
        valueWidget: AppTextWidget(
          bankInfoState.value.bankName,
        ),
      ),

      // Space
      Gap(AppDimensions.marginOrPadding01),

      // Account name
      AppLabelValueWidget(
        isVertical: isVertical,
        label: context.localization.accountName,
        valueWidget: AppTextWidget(
          bankInfoState.value.accountName,
        ),
      ),

      // Space
      Gap(
        AppDimensions.marginOrPadding02,
      ),

      // Account number
      AppLabelValueWidget(
        isVertical: isVertical,
        label: context.localization.accountNumber,
        valueWidget: AppTextWidget(
          bankInfoState.value.accountNumber,
          onTap: () {
            AppClipboardUtils.copy(
              text: bankInfoState.value.accountNumber,
              context: context,
            );
          },
          prefix: AppCopyWidget(
            text: bankInfoState.value.accountNumber,
          ),
          isFlexible: true,
        ),
      ),
    ];

    final List<Widget> fields = [
      // Bank name
      AppLabelValueWidget(
        isVertical: isVertical,
        label: context.localization.bankName,
        valueWidget: AppTextFieldWidget(
          text: bankInfoState.value.bankName,
          textController: bankNameController,
          textAlign: TextAlign.start,
          hintText: AppConstants.spaceText01,
          isEnabled: enabled,
        ),
      ),

      // Space
      Gap(
        AppDimensions.marginOrPadding10,
      ),

      // Account name
      AppLabelValueWidget(
        isVertical: isVertical,
        label: context.localization.accountName,
        valueWidget: AppTextFieldWidget(
          text: bankInfoState.value.accountName,
          textController: accountNameController,
          textAlign: TextAlign.start,
          hintText: AppConstants.spaceText01,
          isEnabled: enabled,
        ),
      ),

      // Space
      Gap(
        AppDimensions.marginOrPadding10,
      ),

      // Account number
      AppLabelValueWidget(
        isVertical: isVertical,
        label: context.localization.accountNumber,
        valueWidget: AppTextFieldWidget(
          text: bankInfoState.value.accountNumber,
          textController: accountNumberController,
          textAlign: TextAlign.start,
          hintText: AppConstants.spaceText01,
          isEnabled: enabled,
        ),
      ),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: isNotPreview ? fields : texts,
    );
  }
}
