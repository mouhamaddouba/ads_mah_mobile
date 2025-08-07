import 'package:ads_mah_mobile/app/core/extensions/colors_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../core/extensions/context_extensions.dart';
import '../core/values/app_colors.dart';
import '../core/values/app_dimensions.dart';
import 'app_text_widget.dart';

class AppSliverAppBarWidget extends HookConsumerWidget {
  final ScrollController? scrollController;
  final double? expandedBarHeight;
  final Widget? flexibleSpaceBarWidget;
  final Widget Function(
    Color? actionBackgroundColor,
    Color? actionColor,
  )? prefixBuilder;
  final Widget Function(
    Color? actionBackgroundColor,
    Color? actionColor,
  )? titleBuilder;
  final Widget Function(
    Color? actionBackgroundColor,
    Color? actionColor,
  )? suffixBuilder;
  final String? title;
  final Color? collapsedActionBackgroundColor;
  final Color? expandedActionBackgroundColor;
  final Color? actionCollapsedColor;
  final Color? actionExpandedColor;
  final Color? titleCollapsedColor;
  final Color? titleExpandedColor;
  final Color? backgroundColor;
  final bool pinned;
  final bool floating;
  final CollapseMode? collapseMode;

  const AppSliverAppBarWidget({
    super.key,
    required this.scrollController,
    this.expandedBarHeight,
    required this.flexibleSpaceBarWidget,
    this.prefixBuilder,
    this.titleBuilder,
    this.suffixBuilder,
    this.title,
    this.collapsedActionBackgroundColor,
    this.expandedActionBackgroundColor,
    this.actionCollapsedColor,
    this.actionExpandedColor,
    this.titleCollapsedColor,
    this.titleExpandedColor,
    this.backgroundColor,
    this.pinned = true,
    this.floating = false,
    this.collapseMode,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isCollapsedState = useState<bool>(
      false,
    );

    final deltaState = useState<double>(
      0.0,
    );

    final scrollOffsetState = useState<double>(
      0.0,
    );

    useEffect(
      () {
        if (scrollController == null) {
          return null;
        }

        void listener() {
          scrollOffsetState.value = scrollController?.offset ?? 0.0;
        }

        scrollController?.addListener(
          listener,
        );

        return () => scrollController?.removeListener(
              listener,
            );
      },
      [],
    );

    final mExpandedBarHeight = expandedBarHeight ?? context.height * 0.30;

    useEffect(
      () {
        isCollapsedState.value = scrollOffsetState.value > (mExpandedBarHeight - AppDimensions.collapsedBarHeight);
        deltaState.value = scrollController?.hasClients == true
            ? (scrollOffsetState.value / (mExpandedBarHeight - AppDimensions.collapsedBarHeight)).clamp(
                0.0,
                1.0,
              )
            : 0.0;

        return null;
      },
      [
        scrollOffsetState.value,
      ],
    );

    final actionBackgroundColor = Color.lerp(
      expandedActionBackgroundColor ?? context.theme.colorScheme.secondary.applyOpacity(),
      collapsedActionBackgroundColor ?? context.theme.scaffoldBackgroundColor,
      deltaState.value,
    );

    final actionColor = Color.lerp(
      actionExpandedColor ?? context.theme.colorScheme.primary,
      actionCollapsedColor ?? context.theme.colorScheme.secondary,
      deltaState.value,
    );

    final titleColor = Color.lerp(
      titleExpandedColor ?? AppColors.transparent,
      titleCollapsedColor ?? context.theme.textTheme.headlineSmall!.color,
      deltaState.value,
    );

    return SliverAppBar(
      pinned: pinned,
      floating: floating,
      snap: false,
      stretch: true,
      expandedHeight: mExpandedBarHeight,
      collapsedHeight: AppDimensions.collapsedBarHeight,
      leadingWidth: AppDimensions.zero,
      leading: const SizedBox.shrink(),
      surfaceTintColor: backgroundColor ?? context.theme.scaffoldBackgroundColor,
      backgroundColor: backgroundColor ?? context.theme.scaffoldBackgroundColor,
      flexibleSpace: FlexibleSpaceBar(
        title: const SizedBox.shrink(),
        background: flexibleSpaceBarWidget,
        collapseMode: collapseMode ?? CollapseMode.parallax,
        expandedTitleScale: 1.0,
        centerTitle: true,
        titlePadding: EdgeInsetsDirectional.only(
          start: AppDimensions.marginOrPadding16,
          top: AppDimensions.marginOrPadding10,
          end: AppDimensions.marginOrPadding16,
          bottom: AppDimensions.marginOrPadding10,
        ),
      ),
      title: Row(
        children: [
          // Prefix
          if (prefixBuilder != null)
            prefixBuilder!.call(
              actionBackgroundColor,
              actionColor,
            ),

          // Space
          if (prefixBuilder != null)
            Gap(
              AppDimensions.marginOrPadding10,
            ),

          // Spacer
          if (title == null && titleBuilder == null) Spacer(),

          // Title builder
          if (titleBuilder != null)
            Expanded(
              child: titleBuilder!.call(
                actionBackgroundColor,
                actionColor,
              ),
            ),

          // Title
          if (title != null && titleBuilder == null)
            Expanded(
              child: AppTextWidget(
                title ?? '',
                fontSize: context.theme.textTheme.headlineSmall!.fontSize!,
                textColor: titleColor,
                fontWeight: context.theme.textTheme.headlineSmall!.fontWeight!,
                // textColor: isDark ? context.theme.colorScheme.onPrimary : context.theme.textTheme.titleLarge!.color,
                maxLines: 2,
              ),
            ),

          // Space
          if (suffixBuilder != null)
            Gap(
              AppDimensions.marginOrPadding10,
            ),

          // Suffix
          if (suffixBuilder != null)
            suffixBuilder!.call(
              actionBackgroundColor,
              actionColor,
            ),
        ],
      ),
    );
  }
}
