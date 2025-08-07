import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:ads_mah_mobile/app/routing/app_router_keys.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../domain/entities/user.dart';
import '../users_sheet_view.dart';

class ChooseUsersWidget extends HookConsumerWidget {
  final String? title;
  final String? roles;
  final String? departmentsCodes;

  final User? user;
  final void Function(
    User? user,
  )? onChanged;
  final bool isEnabled;

  const ChooseUsersWidget({
    super.key,
    this.title,
    this.roles,
    this.departmentsCodes,
    this.user,
    this.onChanged,
    required this.isEnabled,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final userState = useState<User?>(
      user,
    );

    useEffect(
      () {
        userState.value = user;

        return () {};
      },
      [
        user,
      ],
    );

    return AppTextWidget(
      userState.value?.nickName ?? '',
      textColor: isEnabled ? null : context.disabledColor,
      isAutoSized: true,
      withBackground: true,
      suffix: userState.value == null
          ? SizedBox.shrink()
          : AppIconWidget(
              iconData: Icons.clear,
              size: AppDimensions.fontSize20,
              color: isEnabled ? null : context.disabledColor,
              onTap: !isEnabled
                  ? null
                  : () {
                      userState.value = null;

                      onChanged?.call(
                        userState.value,
                      );
                    },
            ),
      onWidgetTap: !isEnabled
          ? null
          : () async {
              final result = await context.showAppModalBottomSheet(
                widget: UsersSheetView(
                  roles: roles,
                  departmentsCodes: departmentsCodes,
                  title: title,
                ),
              );

              final resultNotNullCondition = result != null;

              if (resultNotNullCondition) {
                final selectedUser = result[AppRouterKeys.user] as User?;

                userState.value = selectedUser;

                onChanged!.call(
                  userState.value,
                );
              }
            },
    );
  }
}
