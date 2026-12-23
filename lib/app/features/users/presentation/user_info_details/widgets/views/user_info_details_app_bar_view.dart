import 'dart:ui';

import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/motion/app_pressable.dart';
import 'package:ads_mah_mobile/app/features/complaints/core/values/enums/complaint_target_type_enum.dart';
import 'package:ads_mah_mobile/app/features/complaints/presentation/complaints_view.dart';
import 'package:ads_mah_mobile/app/features/users/presentation/user_info_details/providers/user_info_details_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/routing/app_router_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../users_info/providers/users_info_controller_provider.dart';

/// Floating top bar of the seller profile: transparent over the header, it frosts over and shows
/// the seller's name once the header has scrolled away.
class UserInfoDetailsAppBarView extends HookConsumerWidget {
  final ScrollController? scrollController;
  final bool _alwaysSolid;

  const UserInfoDetailsAppBarView({
    super.key,
    this.scrollController,
  }) : _alwaysSolid = false;

  /// Solid bar, used when the user could not be loaded.
  const UserInfoDetailsAppBarView.fallback({
    super.key,
  })  : scrollController = null,
        _alwaysSolid = true;

  static const _solidAfter = 150.0;

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final scheme = context.theme.colorScheme;
    final isDark = context.theme.brightness == Brightness.dark;
    final top = MediaQuery.paddingOf(context).top;

    final controller = scrollController;
    // Quantized so scrolling rebuilds the bar a handful of times, not every frame
    final step = controller == null
        ? 20
        : useListenableSelector(
            controller,
            () => controller.hasClients ? ((controller.offset - _solidAfter) / 60 * 20).clamp(0, 20).round() : 0,
          );
    final t = _alwaysSolid ? 1.0 : step / 20;

    final isLoading = ref.watch(userInfoDetailsControllerProvider.select((value) => value.isLoading));
    final isFailedLoading = ref.watch(userInfoDetailsControllerProvider.select((value) => value.isFailedLoading));
    final user = ref.watch(userInfoDetailsControllerProvider.select((value) => value.user));
    final currentUser = ref.watch(userInfoDetailsControllerProvider.select((value) => value.currentUser));
    final isCurrentUser = user.id != null && user.id == currentUser?.id;
    final title = isFailedLoading || isLoading ? context.localization.userDetails : user.username ?? context.localization.userDetails;

    Widget circle(IconData icon, VoidCallback onTap) => AppPressable(
          onTap: onTap,
          pressedScale: 0.9,
          child: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: scheme.surface.withValues(alpha: 0.75 - 0.6 * t),
              border: Border.all(color: scheme.onSurface.withValues(alpha: 0.07 * (1 - t))),
            ),
            child: Icon(icon, size: 18, color: scheme.onSurface),
          ),
        );

    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20 * t, sigmaY: 20 * t),
        enabled: t > 0,
        child: Container(
          padding: EdgeInsets.only(top: top),
          height: top + 56,
          decoration: BoxDecoration(
            color: context.theme.scaffoldBackgroundColor.withValues(alpha: (isDark ? 0.80 : 0.86) * t),
            border: Border(bottom: BorderSide(color: scheme.onSurface.withValues(alpha: 0.07 * t))),
          ),
          child: Row(
            children: [
              const SizedBox(width: 14),
              circle(Icons.arrow_back_ios_new_rounded, () => ref.read(goRouterProvider).pop()),
              Expanded(
                child: Opacity(
                  opacity: t,
                  child: Transform.translate(
                    offset: Offset(0, 6 * (1 - t)),
                    child: Text(
                      title,
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: scheme.onSurface),
                    ),
                  ),
                ),
              ),
              if (!isLoading && !isFailedLoading && !isCurrentUser)
                circle(Icons.outlined_flag_rounded, () async {
                  await ref.read(usersInfoControllerProvider.notifier).showComplaint(
                    onStart: () async {
                      await context.showAlertDialog<void>(
                        dialogTypeEnum: DialogTypeEnum.neutral,
                        onClose: () {},
                        content: ComplaintsView(
                          target: ComplaintTargetTypeEnum.user,
                          complaintAboutUserIdValue: user.id,
                        ),
                      );
                    },
                  );
                })
              else
                const SizedBox(width: 40),
              const SizedBox(width: 14),
            ],
          ),
        ),
      ),
    );
  }
}
