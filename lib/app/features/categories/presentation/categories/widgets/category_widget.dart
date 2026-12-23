import 'dart:math' as math;

import 'package:ads_mah_mobile/app/core/motion/app_pressable.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_generative_cover_widget.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_assets_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/skeletonizer/app_skeletonizer_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/categories_controller_provider.dart';
import '../providers/category_widget_index_provider.dart';

class CategoryWidget extends ConsumerWidget {
  const CategoryWidget({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final appAssets = ref.watch(
      appAssetsProvider,
    );

    final isLoadingCategoryViewModels = ref.watch(
      categoriesControllerProvider.select(
        (value) => value.isLoadingCategoryViewModels,
      ),
    );

    final viewModel = ref.watch(
      categoryWidgetViewModelProvider,
    );

    final imageUrl = viewModel.data.imageUrl;
    final title = viewModel.data.title;

    final look = AppCategoryLook.forTitle(title, fallbackId: viewModel.data.id);
    final scheme = Theme.of(context).colorScheme;

    return AppSkeletonizerWidget(
      isLoading: isLoadingCategoryViewModels,
      child: AppPressable(
        onTap: viewModel.data.id == null
            ? null
            : () {
                ref.read(categoriesControllerProvider.notifier).toAdsSearch(
                      categoryId: viewModel.data.id!,
                    );
              },
        child: SizedBox(
          width: 92,
          child: Column(
            children: [
              // Tile with the category's colors and a floating emblem
              Container(
                width: 84,
                height: 84,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(28),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [look.from, look.to],
                  ),
                  boxShadow: [
                    BoxShadow(color: look.to.withValues(alpha: 0.28), blurRadius: 16, offset: const Offset(0, 8)),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(28),
                  child: imageUrl != null && imageUrl.startsWith('http')
                      ? AppImageWidget(
                          path: imageUrl,
                          width: 84,
                          height: 84,
                          fit: BoxFit.cover,
                          disablePreview: true,
                        )
                      : _FloatingEmblem(
                          icon: look.icon,
                          phase: (viewModel.data.id ?? 0) * 0.37,
                        ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                title ?? '',
                maxLines: 2,
                textAlign: TextAlign.center,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700, height: 1.3, color: scheme.onSurface),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Emblem that bobs gently, each tile slightly out of phase with its neighbours.
class _FloatingEmblem extends StatefulWidget {
  final IconData icon;
  final double phase;

  const _FloatingEmblem({
    required this.icon,
    required this.phase,
  });

  @override
  State<_FloatingEmblem> createState() => _FloatingEmblemState();
}

class _FloatingEmblemState extends State<_FloatingEmblem> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 3200))..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _c,
      builder: (context, _) {
        final a = (_c.value + widget.phase) * math.pi * 2;
        return Stack(
          children: [
            Positioned(
              right: -14,
              bottom: -16,
              child: Icon(widget.icon, size: 64, color: Colors.black.withValues(alpha: 0.10)),
            ),
            Center(
              child: Transform.translate(
                offset: Offset(0, math.sin(a) * 3),
                child: Transform.rotate(
                  angle: math.sin(a + 1) * 0.06,
                  child: Icon(widget.icon, size: 38, color: Colors.white),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
