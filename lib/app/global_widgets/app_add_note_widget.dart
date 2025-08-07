import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/generic/text_sheet/text_sheet_view.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_ripple_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../routing/app_router_keys.dart';

class AppAddNoteWidget extends HookWidget {
  final String initialValue;
  final bool withBackground;
  final void Function(
    String? text,
  )? onChange;

  const AppAddNoteWidget({
    super.key,
    this.initialValue = '',
    this.withBackground = false,
    required this.onChange,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    final note = useState<String>(
      initialValue,
    );

    final addOrEdit = note.value.isEmpty ? context.localization.add : context.localization.edit;

    return AppRippleWidget(
      onTap: () async {
        final result = await context.showAppModalBottomSheet(
          widget: TextSheetView(
            title: context.localization.noteDetails,
            initialText: note.value,
            isEnabled: true,
          ),
        );

        final resultIsNotNull = result != null;

        if (resultIsNotNull) {
          final text = result[AppRouterKeys.text] as String?;
          note.value = text ?? '';

          onChange?.call(
            text,
          );
        }
      },
      child: Ink(
        padding: EdgeInsets.all(
          AppDimensions.marginOrPadding08,
        ),
        decoration: BoxDecoration(
          color: withBackground ? context.theme.scaffoldBackgroundColor : null,
          borderRadius: BorderRadius.circular(
            AppDimensions.radius08,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: context.width,
              child: AppTextWidget(
                context.localization.doYouHaveAnyComments,
                fontSize: context.theme.textTheme.titleMedium?.fontSize,
                fontWeight: context.theme.textTheme.titleLarge?.fontWeight,
                prefix: AppIconWidget(
                  iconData: MdiIcons.messageOutline,
                ),
                suffix: AppTextWidget(
                  addOrEdit,
                  isUnderlineShown: true,
                ),
              ),
            ),

            // Note
            if (note.value.isNotEmpty)
              Padding(
                padding: const EdgeInsetsDirectional.symmetric(
                  horizontal: AppDimensions.marginOrPadding30,
                ),
                child: AppTextWidget(
                  note.value,
                  maxLines: 1,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
