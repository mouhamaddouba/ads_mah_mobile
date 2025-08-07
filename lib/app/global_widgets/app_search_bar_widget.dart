import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:ads_mah_mobile/app/core/themes/providers/is_dark_mode_provider.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_back_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_search_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class AppSearchBarWidget extends HookConsumerWidget {
  final String? title;
  final Widget? titleWidget;
  final Widget? suffixAppBar;
  final Widget? suffixTextFiled;
  final Color? suffixIconColor;
  final String search;
  final bool isSearching;
  final bool withBack;
  final Future<void> Function()? onBack;
  final void Function(
    String? text,
  )? onSearch;

  const AppSearchBarWidget({
    super.key,
    this.title,
    this.titleWidget,
    this.suffixAppBar,
    this.suffixTextFiled,
    this.suffixIconColor,
    this.search = '',
    this.isSearching = false,
    this.withBack = true,
    this.onBack,
    required this.onSearch,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isSearchingState = useState<bool>(
      isSearching,
    );

    final searchState = useState<String?>(
      search,
    );

    final searchTextEditingController = useTextEditingController(
      text: searchState.value,
    );

    useEffect(
      () {
        if (search != searchState.value) {
          searchState.value = search;
          searchTextEditingController.text = search;
        }

        return null;
      },
      [
        search,
      ],
    );

    useEffect(
      () {
        if (searchTextEditingController.text != searchState.value) {
          searchState.value = searchTextEditingController.text;
        }

        return null;
      },
      [
        searchTextEditingController.text,
      ],
    );

    useEffect(
      () {
        void searchListener() {
          searchState.value = searchTextEditingController.text;
        }

        searchTextEditingController.addListener(
          searchListener,
        );

        return () {
          searchTextEditingController.removeListener(
            searchListener,
          );
        };
      },
      null,
    );

    final isDarkMode = ref.watch(
      isDarkModeProvider,
    );

    return Row(
      children: [
        // Back
        if (withBack || isSearchingState.value)
          AppBackWidget(
            onTap: onBack ??
                () async {
                  if (!isSearchingState.value) {
                    return context.pop();
                  }

                  isSearchingState.value = !isSearchingState.value;

                  searchTextEditingController.clear();

                  onSearch?.call(
                    searchState.value,
                  );
                },
          ).addMargin(
            end: AppDimensions.marginOrPadding10,
          ),

        // Title
        if (!isSearchingState.value && title.isNotNullOrEmpty)
          Expanded(
            child: AppTextWidget(
              title!,
              textAlign: TextAlign.start,
              fontSize: context.theme.textTheme.headlineSmall!.fontSize!,
              textColor: context.theme.textTheme.headlineSmall!.color,
              fontWeight: context.theme.textTheme.headlineSmall!.fontWeight!,
            ),
          ),

        if (!isSearchingState.value && title.isNullOrEmpty && titleWidget != null)
          Expanded(
            child: titleWidget!,
          ),

        // suffixAppBar
        if (!isSearchingState.value && suffixAppBar != null) suffixAppBar!,

        // Search
        if (!isSearchingState.value)
          AppSearchWidget(
            backgroundColor: context.theme.scaffoldBackgroundColor,
            isFilled: true,
            iconColor: isDarkMode ? context.theme.colorScheme.onPrimary : context.theme.colorScheme.primary,
            onTap: () {
              isSearchingState.value = !isSearchingState.value;
            },
          ),

        // Search
        if (isSearchingState.value)
          Expanded(
            child: AppTextFieldWidget(
              text: searchState.value ?? '',
              height: AppDimensions.height40,
              hintText: context.localization.search,
              textController: searchTextEditingController,
              maxLines: 1,
              textInputAction: TextInputAction.search,
              onFieldSubmitted: (
                String text,
              ) {
                onSearch?.call(
                  text,
                );
              },
              prefixIconData: Icons.search,
              suffixIconData: searchState.value?.isEmpty == true ? null : Icons.clear,
              onSuffixIconTap: () {
                searchTextEditingController.clear();

                onSearch?.call(
                  searchState.value,
                );
              },
              textAlign: TextAlign.start,
              suffixIcon: suffixTextFiled,
            ),
          ),
      ],
    );
  }
}
