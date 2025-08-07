import 'package:ads_mah_mobile/app/core/extensions/colors_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_ripple_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gap/gap.dart';

class AppCollapsibleItemWidget extends HookWidget {
  final CollapsibleItem collapsibleItem;
  final Widget Function(
    BuildContext context,
    bool isExpanded,
  )? headerBuilder;
  final Widget Function(
    BuildContext context,
    int contentIndex,
  )? contentBuilder;
  final Widget? content;

  const AppCollapsibleItemWidget({
    super.key,
    required this.collapsibleItem,
    this.headerBuilder,
    required this.contentBuilder,
    this.content,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    final isExpanded = useState<bool>(
      collapsibleItem.isExpanded,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        // Header
        AppRippleWidget(
          onTap: () {
            isExpanded.value = !isExpanded.value;
          },
          borderRadius: BorderRadius.zero,
          child: headerBuilder == null
              ? _headerBuilder(
                  context: context,
                  isExpanded: isExpanded.value,
                  title: collapsibleItem.getTitle(),
                )
              : headerBuilder!(
                  context,
                  isExpanded.value,
                ),
        ),

        // Space
        if (isExpanded.value)
          const Gap(
            AppDimensions.marginOrPadding10,
          ),

        // Content builder
        if (isExpanded.value && contentBuilder != null)
          Container(
            margin: const EdgeInsetsDirectional.symmetric(
              horizontal: AppDimensions.marginOrPadding10,
            ),
            child: Wrap(
              runSpacing: AppDimensions.marginOrPadding10,
              children: List.generate(
                collapsibleItem.contentDataList.length,
                (contentIndex) => contentBuilder!(
                  context,
                  contentIndex,
                ),
              ),
            ),
          ),

        // Content widget
        if (isExpanded.value && contentBuilder == null && content != null)
          Container(
            margin: const EdgeInsetsDirectional.symmetric(
              horizontal: AppDimensions.marginOrPadding10,
            ),
            child: content,
          ),
      ],
    );
  }

  Widget _headerBuilder({
    required BuildContext context,
    required bool isExpanded,
    required String title,
  }) {
    return Container(
      padding: const EdgeInsetsDirectional.all(
        AppDimensions.marginOrPadding10,
      ),
      color: AppColors.gray02.applyOpacity(),
      child: Row(
        children: [
          // Name
          Expanded(
            child: AppTextWidget(
              title,
              fontSize: AppDimensions.fontSize16,
              textColor: context.theme.textTheme.titleMedium!.color,
              textAlign: TextAlign.start,
            ),
          ),

          // Space
          const Gap(
            AppDimensions.marginOrPadding10,
          ),

          // Icon
          AppIconWidget(
            iconData: isExpanded ? Icons.keyboard_arrow_up_rounded : Icons.keyboard_arrow_down_rounded,
            color: context.theme.textTheme.titleMedium!.color,
            size: AppDimensions.iconSize20,
          ),
        ],
      ),
    );
  }
}

class CollapsibleItem<HeaderData, ContentData> {
  final HeaderData headerData;
  final List<ContentData> contentDataList;
  final bool isExpanded;
  final String Function() getTitle;

  CollapsibleItem({
    required this.headerData,
    required this.contentDataList,
    required this.isExpanded,
    required this.getTitle,
  });

  CollapsibleItem<HeaderData, ContentData> copyWith({
    HeaderData? headerData,
    List<ContentData>? contentDataList,
    bool? isExpanded,
    String Function()? getTitle,
  }) =>
      CollapsibleItem<HeaderData, ContentData>(
        headerData: headerData ?? this.headerData,
        contentDataList: contentDataList ?? this.contentDataList,
        isExpanded: isExpanded ?? this.isExpanded,
        getTitle: getTitle ?? this.getTitle,
      );
}
