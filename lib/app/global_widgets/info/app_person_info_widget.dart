import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/shared/domain/entities/info/person_info.dart';
import 'package:ads_mah_mobile/app/features/shared/domain/entities/info/phone_number_info.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/info/app_phone_numbers_info_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gap/gap.dart';

class AppPersonInfoWidget extends HookWidget {
  final String label;

  final PersonInfo? personInfo;
  final bool isEnabled;
  final ValueChanged<PersonInfo?> onChanged;

  const AppPersonInfoWidget({
    super.key,
    required this.label,
    required this.personInfo,
    required this.isEnabled,
    required this.onChanged,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    final personInfoState = useState<PersonInfo>(
      personInfo ?? PersonInfo.defaultObj(),
    );

    final nameController = useTextEditingController(
      text: personInfoState.value.name,
    );

    useEffect(
      () {
        void nameListener() {
          personInfoState.value = personInfoState.value.copyWith(
            name: nameController.text,
          );

          onChanged(
            personInfoState.value,
          );
        }

        nameController.addListener(
          nameListener,
        );

        return () {
          nameController.removeListener(
            nameListener,
          );
        };
      },
      [
        nameController,
      ],
    );

    return Column(
      children: [
        // Name
        AppLabelValueWidget(
          label: label,
          valueWidget: AppTextFieldWidget(
            text: personInfoState.value.name,
            textController: nameController,
            prefixIconData: Icons.co_present_outlined,
            textAlign: TextAlign.start,
            hintText: null,
            isEnabled: isEnabled,
          ),
        ),

        // Space
        Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Phone numbers
        AppPhoneNumbersInfoWidget(
          phoneNumbers: personInfoState.value.phoneNumbers,
          isEnabled: isEnabled,
          onChanged: (
            List<PhoneNumberInfo> value,
          ) {
            personInfoState.value = personInfoState.value.copyWith(
              phoneNumbers: value,
            );

            onChanged(
              personInfoState.value,
            );
          },
        ),
      ],
    );
  }
}
