import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_ripple_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_advanced_switch/flutter_advanced_switch.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../l10n/providers/is_rtl_provider.dart';
import '../core/values/app_colors.dart';
import '../core/values/app_dimensions.dart';
import 'app_text_widget.dart';

class AppSwitchWidget extends HookConsumerWidget {
  final bool initialValue;
  final String text;
  final Widget? activeChild;
  final Widget? inactiveChild;
  final Function(
    bool value,
  )? onChanged;

  final bool isTextFirst;
  final bool isExpandedText;
  final bool isEnabled;

  const AppSwitchWidget({
    super.key,
    this.initialValue = false,
    this.text = '',
    this.activeChild,
    this.inactiveChild,
    this.onChanged,
    this.isTextFirst = false,
    this.isExpandedText = false,
    this.isEnabled = true,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isRtl = ref.watch(
      isRtlProvider,
    );

    final isChecked = useState<bool>(
      initialValue,
    );

    isChecked.addListener(
      () {
        onChanged?.call(
          isChecked.value,
        );
      },
    );

    Widget textWidget = AppTextWidget(
      text,
      textColor: isChecked.value ? context.theme.colorScheme.primary : AppColors.black02,
    );

    if (isExpandedText) {
      textWidget = Expanded(
        child: textWidget,
      );
    }

    var content = [
      // Switch
      ValueListenableBuilder(
        valueListenable: isChecked,
        builder: (
          BuildContext context,
          bool value,
          Widget? child,
        ) {
          return AdvancedSwitch(
            initialValue: initialValue,
            controller: isChecked,
            activeChild: activeChild,
            inactiveChild: inactiveChild,
            width: 46.0,
            height: 26.0,
            enabled: isEnabled,
            disabledOpacity: 0.5,
            activeColor: context.theme.colorScheme.primary,
            inactiveColor: AppColors.gray05,
            // thumb: Container(
            //   decoration: BoxDecoration(
            //     color: context.theme.scaffoldBackgroundColor,
            //     shape: BoxShape.circle,
            //   ),
            // ),
            decoration: const BoxDecoration(
              borderRadius: BorderRadius.all(
                Radius.circular(
                  AppDimensions.radius15,
                ),
              ),
            ),
          );
        },
      ),

      // Space
      if (text.isNotEmpty)
        const SizedBox(
          width: AppDimensions.marginOrPadding08,
        ),

      // Text
      if (text.isNotEmpty) textWidget,
    ];

    if (isTextFirst) {
      content = content.reversed.toList();
    }

    return AppRippleWidget(
      onTap: () {
        isChecked.value = !isChecked.value;
      },
      child: Row(
        textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
        children: content,
      ),
    );
  }
}