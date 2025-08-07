import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

class AppSwipeIndicatorWidget extends HookWidget {
  final int itemsCount;
  final int activeItemIndex;

  const AppSwipeIndicatorWidget({
    super.key,
    required this.itemsCount,
    required this.activeItemIndex,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    final shouldShowIndicator = itemsCount > 1;

    if (!shouldShowIndicator) {
      return SizedBox.shrink();
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List<Widget>.generate(
        itemsCount,
        (
          int index,
        ) =>
            Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.marginOrPadding04,
          ),
          child: Container(
            height: AppDimensions.marginOrPadding10,
            width: activeItemIndex == index ? AppDimensions.marginOrPadding20 : AppDimensions.marginOrPadding10,
            decoration: BoxDecoration(
              color: activeItemIndex == index ? context.theme.colorScheme.primary : context.theme.hoverColor,
              borderRadius: BorderRadius.all(
                Radius.circular(
                  AppDimensions.radius08,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

//

// class AppSwipeIndicatorWidget extends HookWidget {
//   final int itemsCount;
//   final int activeItemIndex;
//   final void Function(
//       int index,
//       )? onChanged;
//
//   const AppSwipeIndicatorWidget({
//     super.key,
//     required this.itemsCount,
//     required this.activeItemIndex,
//     required this.onChanged,
//   });
//
//   @override
//   Widget build(
//       BuildContext context,
//       ) {
//     final shouldShowIndicator = itemsCount > 1;
//
//     if (!shouldShowIndicator) {
//       return SizedBox.shrink();
//     }
//
//     final activeItemIndexState = useState<int>(
//       activeItemIndex,
//     );
//
//     activeItemIndexState.addListener(
//           () {
//         onChanged?.call(
//           activeItemIndexState.value,
//         );
//       },
//     );
//
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: List<Widget>.generate(
//         itemsCount,
//             (
//             int index,
//             ) {
//           return Padding(
//             padding: const EdgeInsets.symmetric(
//               horizontal: AppDimensions.marginOrPadding04,
//             ),
//             child: Container(
//               height: AppDimensions.marginOrPadding10,
//               width: activeItemIndexState.value == index ? AppDimensions.marginOrPadding20 : AppDimensions.marginOrPadding10,
//               decoration: BoxDecoration(
//                 color: activeItemIndexState.value == index ? context.theme.colorScheme.primary : context.theme.hoverColor,
//                 borderRadius: BorderRadius.all(
//                   Radius.circular(
//                     AppDimensions.radius08,
//                   ),
//                 ),
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }
