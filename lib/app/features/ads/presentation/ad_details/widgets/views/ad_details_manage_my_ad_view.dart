import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/motion/app_motion.dart';
import 'package:ads_mah_mobile/app/core/motion/app_orbit_loader.dart';
import 'package:ads_mah_mobile/app/core/motion/app_pressable.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/values/enums/ad_status_enum.dart';
import '../../../ads/widgets/views/manage_controls/ads_manage_controls_delete_view.dart';
import '../../providers/ad_details_controller_provider.dart';
import 'ad_details_section_title_view.dart';

/// Owner tools: pause/resume, edit and delete, as calm rows on one card.
class AdDetailsManageMyAdView extends ConsumerWidget {
  const AdDetailsManageMyAdView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final scheme = Theme.of(context).colorScheme;
    final status = ref.watch(
      adDetailsControllerProvider.select(
        (value) => value.viewModel.data.status,
      ),
    );

    final isDoingManageAdOperation = ref.watch(
      adDetailsControllerProvider.select(
        (value) => value.isDoingManageAdOperation,
      ),
    );

    final isPublished = status == AdStatusEnum.published;
    final danger = scheme.error;

    final rows = <Widget>[
      _ManageRow(
        icon: isPublished ? Icons.pause_rounded : Icons.play_arrow_rounded,
        label: isPublished ? context.localization.temporarilyPauseAdPublication : context.localization.resumeAdPublication,
        color: scheme.primary,
        onTap: () async {
          final controller = ref.read(
            adDetailsControllerProvider.notifier,
          );
          await controller.toggleAdStatus(
            onSuccess: (
              String message,
            ) async {
              if (context.mounted) context.showToast(message);
            },
            onFailure: (
              String message,
              DialogTypeEnum dialogTypeEnum,
            ) async {},
          );
        },
      ),
      if (isPublished)
        _ManageRow(
          icon: Icons.edit_rounded,
          label: context.localization.editAd,
          color: scheme.tertiary,
          onTap: () => ref.read(adDetailsControllerProvider.notifier).editAd(),
        ),
      _ManageRow(
        icon: Icons.delete_outline_rounded,
        label: context.localization.deleteAd,
        color: danger,
        onTap: () async {
          await context.showAlertDialog<void>(
            dialogTypeEnum: DialogTypeEnum.neutral,
            content: const AdsManageControlsDeleteView(),
            onOk: () async {
              context.pop();

              final controller = ref.read(
                adDetailsControllerProvider.notifier,
              );
              await controller.deleteAd(
                onSuccess: (
                  String message,
                ) async {
                  if (!context.mounted) return;
                  context.pop();
                  context.showToast(message);
                },
                onFailure: (
                  String message,
                  DialogTypeEnum dialogTypeEnum,
                ) async {},
              );
            },
            onCancel: () {
              context.pop();
            },
          );
        },
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AdDetailsSectionTitleView(
          title: context.localization.manageMyClassifiedAd,
          icon: Icons.tune_rounded,
        ),
        const SizedBox(height: 12),
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: scheme.surface,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: scheme.onSurface.withValues(alpha: 0.07)),
          ),
          child: AnimatedSwitcher(
            duration: AppMotion.medium,
            child: isDoingManageAdOperation
                ? const Padding(
                    key: ValueKey('busy'),
                    padding: EdgeInsets.all(28),
                    child: Center(child: AppOrbitLoader(size: 36)),
                  )
                : Column(
                    key: const ValueKey('rows'),
                    children: [
                      for (var i = 0; i < rows.length; i++) ...[
                        if (i > 0) Divider(height: 1, indent: 64, color: scheme.onSurface.withValues(alpha: 0.07)),
                        rows[i],
                      ],
                    ],
                  ),
          ),
        ),
      ],
    );
  }
}

class _ManageRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _ManageRow({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return AppPressable(
      onTap: onTap,
      pressedScale: 0.98,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        child: Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(color: color.withValues(alpha: 0.12), shape: BoxShape.circle),
              child: Icon(icon, size: 19, color: color),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.w700, color: scheme.onSurface),
              ),
            ),
            Icon(Icons.chevron_right_rounded, color: scheme.onSurface.withValues(alpha: 0.3), textDirection: Directionality.of(context)),
          ],
        ),
      ),
    );
  }
}
