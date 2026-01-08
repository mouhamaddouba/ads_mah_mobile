import 'package:ads_mah_mobile/app/core/extensions/colors_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/chat_details_controller_provider.dart';

/// Review section for submitting or ignoring review requests.
class ChatDetailsReviewView extends HookConsumerWidget {
  const ChatDetailsReviewView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final commentController = useTextEditingController();
    final rating = useState(
      0.0,
    );

    return Container(
      margin: EdgeInsets.all(
        AppDimensions.marginOrPadding12,
      ),
      padding: EdgeInsets.all(
        AppDimensions.marginOrPadding16,
      ),
      decoration: BoxDecoration(
        color: context.theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(
          AppDimensions.radius16,
        ),
        border: Border.all(
          color: context.theme.colorScheme.primary.applyOpacity(
            value: AppConstants.opacity_03,
          ),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Title
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                context.localization.rateYourExperience,
                style: context.theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              IconButton(
                onPressed: () {
                  final controller = ref.read(
                    chatDetailsControllerProvider.notifier,
                  );
                  controller.ignoreReview();
                },
                icon: const Icon(
                  Icons.close,
                ),
                iconSize: AppDimensions.iconSize20,
              ),
            ],
          ),

          Gap(
            AppDimensions.marginOrPadding12,
          ),

          // Rating stars
          Center(
            child: RatingBar.builder(
              initialRating: rating.value,
              minRating: 1,
              direction: Axis.horizontal,
              allowHalfRating: true,
              itemCount: 5,
              itemPadding: const EdgeInsets.symmetric(
                horizontal: 4.0,
              ),
              itemBuilder:
                  (
                    context,
                    _,
                  ) => Icon(
                    Icons.star,
                    color: context.theme.colorScheme.primary,
                  ),
              onRatingUpdate:
                  (
                    value,
                  ) {
                    rating.value = value;
                  },
            ),
          ),

          Gap(
            AppDimensions.marginOrPadding16,
          ),

          // Comment field
          TextField(
            controller: commentController,
            decoration: InputDecoration(
              hintText: context.localization.writeYourReview,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(
                  AppDimensions.radius12,
                ),
              ),
              contentPadding: const EdgeInsets.all(
                AppDimensions.marginOrPadding12,
              ),
            ),
            maxLines: 3,
          ),

          Gap(
            AppDimensions.marginOrPadding16,
          ),

          // Submit button
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () {
                    final controller = ref.read(
                      chatDetailsControllerProvider.notifier,
                    );
                    controller.ignoreReview();
                  },
                  child: Text(
                    context.localization.ignore,
                  ),
                ),
              ),
              Gap(
                AppDimensions.marginOrPadding12,
              ),
              Expanded(
                child: AppButtonWidget(
                  text: context.localization.submit,
                  isGradient: false,
                  onPressed: () {
                    if (rating.value == 0) {
                      context.showToast(
                        context.localization.pleaseSelectRating,
                      );
                      return;
                    }

                    final controller = ref.read(
                      chatDetailsControllerProvider.notifier,
                    );
                    controller.submitReview(
                      rating: rating.value.toInt(),
                      comment: commentController.text,
                      onFailure:
                          (
                            message,
                            dialogType,
                          ) async {
                            await context.showAlertDialog(
                              message: message,
                              dialogTypeEnum: dialogType,
                              onOk: () => context.pop(),
                            );
                          },
                      onSuccess: () {
                        context.showToast(
                          context.localization.reviewSubmitted,
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
