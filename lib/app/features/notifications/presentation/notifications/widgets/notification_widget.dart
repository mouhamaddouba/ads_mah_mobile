import 'package:ads_mah_mobile/app/core/motion/app_pressable.dart';
import 'package:ads_mah_mobile/app/features/notifications/presentation/notifications/providers/notifications_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/skeletonizer/app_skeletonizer_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/notification_widget_view_model_provider.dart';

/// What an announcement is about, guessed from its words, so each card gets its own icon and tint.
enum _NotificationKind {
  offer(Icons.local_offer_rounded),
  safety(Icons.verified_user_outlined),
  feature(Icons.auto_awesome_rounded),
  general(Icons.campaign_rounded);

  final IconData icon;

  const _NotificationKind(this.icon);

  static _NotificationKind of(String text) {
    bool has(List<String> words) => words.any(text.toLowerCase().contains);
    if (has(['روّج', 'روج', 'خصم', 'عرض', '%', 'promo', 'discount', 'offer', 'sale'])) return offer;
    if (has(['أمان', 'امان', 'نصيحة', 'احذر', 'احتيال', 'safety', 'scam', 'tip'])) return safety;
    if (has(['ميزة', 'جديد', 'جديدة', 'تحديث', 'feature', 'new', 'update'])) return feature;
    return general;
  }
}

/// One announcement as a soft card: an icon tile for its kind, title and text, and a small
/// arrow when it leads somewhere.
class NotificationWidget extends ConsumerWidget {
  const NotificationWidget({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final scheme = Theme.of(context).colorScheme;
    final isLoading = ref.watch(notificationsControllerProvider.select((value) => value.isLoading));
    final viewModel = ref.watch(notificationWidgetViewModelProvider);

    final imageUrl = viewModel.data.imageUrl;
    final title = viewModel.data.title ?? '';
    final description = viewModel.data.description ?? '';
    final actionUrl = viewModel.data.actionUrl;
    final kind = _NotificationKind.of('$title $description');

    final tint = switch (kind) {
      _NotificationKind.offer => scheme.tertiary,
      _NotificationKind.safety => const Color(0xFF4F7CAC),
      _NotificationKind.feature => const Color(0xFF8A6BBE),
      _NotificationKind.general => scheme.primary,
    };

    final hasImage = imageUrl != null && imageUrl.isNotEmpty;

    return AppSkeletonizerWidget(
      isLoading: isLoading,
      child: AppPressable(
        pressedScale: 0.98,
        onTap: () {
          ref.read(notificationsControllerProvider.notifier).toUrl(url: actionUrl);
        },
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: scheme.surface,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: scheme.onSurface.withValues(alpha: 0.07)),
            boxShadow: [
              BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 16, offset: const Offset(0, 6)),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Kind
                  Container(
                    width: 46,
                    height: 46,
                    decoration: BoxDecoration(
                      color: tint.withValues(alpha: 0.13),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Icon(kind.icon, color: tint, size: 23),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: TextStyle(fontSize: 16, height: 1.35, fontWeight: FontWeight.w800, color: scheme.onSurface),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          description,
                          style: TextStyle(fontSize: 14, height: 1.6, color: scheme.onSurface.withValues(alpha: 0.62)),
                        ),
                      ],
                    ),
                  ),
                  if (actionUrl != null && actionUrl.isNotEmpty) ...[
                    const SizedBox(width: 8),
                    Padding(
                      padding: const EdgeInsets.only(top: 12),
                      child: Icon(Icons.north_west_rounded, size: 18, color: scheme.onSurface.withValues(alpha: 0.35)),
                    ),
                  ],
                ],
              ),
              if (hasImage) ...[
                const SizedBox(height: 14),
                ClipRRect(
                  borderRadius: BorderRadius.circular(18),
                  child: AspectRatio(
                    aspectRatio: 16 / 9,
                    child: AppImageWidget(
                      path: imageUrl,
                      fit: BoxFit.cover,
                      radius: 0,
                      isPadding: false,
                      disablePreview: false,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
