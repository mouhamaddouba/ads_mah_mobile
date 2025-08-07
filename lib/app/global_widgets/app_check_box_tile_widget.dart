import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_check_box_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gap/gap.dart';

class AppCheckBoxTileWidget extends HookWidget {
  final bool value;
  final String? title;
  final Widget? titleWidget;
  final String? subTitle;
  final Widget? subTitleWidget;
  final Widget? suffixWidget;
  final void Function(
    bool value,
  ) onChanged;
  final bool enabled;

  const AppCheckBoxTileWidget({
    super.key,
    required this.value,
    this.title,
    this.titleWidget,
    this.subTitle,
    this.subTitleWidget,
    this.suffixWidget,
    required this.onChanged,
    this.enabled = true,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    var isCheckedState = useState<bool>(
      value,
    );

    useEffect(
      () {
        if (value != isCheckedState.value) {
          isCheckedState.value = value;
        }

        return null;
      },
      [
        value,
      ],
    );

    return AppContainerWidget(
      onTap: () {
        isCheckedState.value = !isCheckedState.value;
        onChanged(
          isCheckedState.value,
        );
      },
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              AppCheckBoxWidget(
                value: isCheckedState.value,
                onChanged: (
                  bool value,
                ) {
                  isCheckedState.value = value;
                  onChanged(
                    isCheckedState.value,
                  );
                },
              ),

              // Space
              Gap(
                AppDimensions.marginOrPadding10,
              ),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // title
                  if (title != null)
                    AppTextWidget(
                      title!,
                    ),

                  if (titleWidget != null) titleWidget!,

                  if (subTitle != null)
                    AppTextWidget(
                      subTitle!,
                    ),

                  if (subTitleWidget != null) subTitleWidget!,
                ],
              ),
            ],
          ),

          // Suffix widget
          if (suffixWidget != null)
            suffixWidget!.addMargin(
              start: AppDimensions.marginOrPadding10,
            ),
        ],
      ),
    );
  }
}
