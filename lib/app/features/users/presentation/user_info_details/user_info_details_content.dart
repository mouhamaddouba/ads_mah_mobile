import 'package:ads_mah_mobile/app/core/motion/app_settle_in.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'providers/user_info_details_controller_provider.dart';
import 'widgets/views/user_info_details_app_bar_view.dart';
import 'widgets/views/user_info_details_header_view.dart';
import 'widgets/views/user_info_details_tab_view.dart';

/// Seller profile: a soft header tinted with the seller's own colors, stats that count up,
/// a follow button, then their ads and reviews behind a sliding segmented control.
class UserInfoDetailsContent extends HookConsumerWidget {
  const UserInfoDetailsContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isFailedLoading = ref.watch(
      userInfoDetailsControllerProvider.select(
        (value) => value.isFailedLoading,
      ),
    );

    final isLoading = ref.watch(
      userInfoDetailsControllerProvider.select(
        (value) => value.isLoading,
      ),
    );

    final scrollController = useScrollController();

    if (isFailedLoading) {
      return const SafeArea(child: UserInfoDetailsAppBarView.fallback());
    }

    final bottom = MediaQuery.paddingOf(context).bottom;

    return Stack(
      children: [
        CustomScrollView(
          controller: scrollController,
          physics: const BouncingScrollPhysics(
            parent: AlwaysScrollableScrollPhysics(),
          ),
          slivers: [
            const SliverToBoxAdapter(
              child: UserInfoDetailsHeaderView(),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(20, 8, 20, 40 + bottom),
                child: isLoading
                    ? const SizedBox(height: 240)
                    : const AppSettleIn(
                        index: 6,
                        child: UserInfoDetailsTabView(),
                      ),
              ),
            ),
          ],
        ),
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: UserInfoDetailsAppBarView(scrollController: scrollController),
        ),
      ],
    );
  }
}
