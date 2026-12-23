import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/motion/app_pressable.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ad_details/providers/ad_details_controller_provider.dart';
import 'package:ads_mah_mobile/app/features/complaints/core/values/enums/complaint_target_type_enum.dart';
import 'package:ads_mah_mobile/app/features/complaints/presentation/complaints_view.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

/// Quiet "report this ad" link, centered, never shouting.
class AdDetailsAdComplaintView extends ConsumerWidget {
  const AdDetailsAdComplaintView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final scheme = Theme.of(context).colorScheme;
    final id = ref.watch(
      adDetailsControllerProvider.select(
        (value) => value.viewModel.data.id,
      ),
    );
    final color = scheme.onSurface.withValues(alpha: 0.5);

    return Center(
      child: AppPressable(
        onTap: () async {
          final controller = ref.read(
            adDetailsControllerProvider.notifier,
          );
          await controller.showComplaint(
            onStart: () async {
              await context.showAlertDialog<void>(
                dialogTypeEnum: DialogTypeEnum.neutral,
                onClose: () {},
                content: ComplaintsView(
                  target: ComplaintTargetTypeEnum.ad,
                  adIdValue: id,
                ),
              );
            },
          );
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.outlined_flag_rounded, size: 17, color: color),
              const SizedBox(width: 6),
              Text(
                context.localization.reportThisAd,
                style: TextStyle(color: color, fontSize: 13.5, fontWeight: FontWeight.w700, decoration: TextDecoration.underline, decorationColor: color.withValues(alpha: 0.3)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
