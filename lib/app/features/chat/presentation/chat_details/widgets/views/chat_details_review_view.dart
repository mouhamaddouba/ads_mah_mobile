import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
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

    final isIgnoring = useState(false);
    final isSubmitting = useState(false);

    final hasReviewPending = ref.watch(
      chatDetailsControllerProvider.select(
        (value) => value.hasReviewPending,
      ),
    );

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.marginOrPadding16,
        vertical: AppDimensions.marginOrPadding12,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(AppDimensions.radius20),
          topRight: Radius.circular(AppDimensions.radius20),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Left: Buttons Column
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Ignore Button
              if (hasReviewPending)
                SizedBox(
                  width: 70,
                  child: OutlinedButton(
                    onPressed: isIgnoring.value
                        ? null
                        : () async {
                            isIgnoring.value = true;
                            try {
                              await ref.read(chatDetailsControllerProvider.notifier).ignoreReview(
                                onFailure: (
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
                                    context.localization.success,
                                  );
                                },
                              );
                            } finally {
                              isIgnoring.value = false;
                            }
                          },
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      side: BorderSide(color: Colors.grey.shade400),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppDimensions.radius08),
                      ),
                    ),
                    child: isIgnoring.value
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.grey,
                            ),
                          )
                        : Text(
                            context.localization.ignore,
                            style: context.theme.textTheme.bodyMedium?.copyWith(
                              color: Colors.grey.shade700,
                            ),
                          ),
                  ),
                ),
              if (rating.value > 0) ...[
                if (hasReviewPending) const Gap(AppDimensions.marginOrPadding08),
                // Send Button
                SizedBox(
                  width: 70,
                  child: isSubmitting.value
                      ? Center(
                          child: SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: context.theme.colorScheme.primary,
                            ),
                          ),
                        )
                      : AppButtonWidget(
                          text: context.localization.submit,
                          isGradient: false,
                          color: context.theme.colorScheme.primary, // App Red
                          radius: AppDimensions.radius08,
                          height: 40,
                          onPressed: () async {
                            if (rating.value == 0) {
                              context.showToast(context.localization.pleaseSelectRating);
                              return;
                            }

                            isSubmitting.value = true;
                            try {
                              await ref.read(chatDetailsControllerProvider.notifier).submitReview(
                                    rating: rating.value.toInt(),
                                    comment: commentController.text,
                                    onFailure: (message, dialogType) async {
                                      await context.showAlertDialog(
                                        message: message,
                                        dialogTypeEnum: dialogType,
                                        onOk: () => context.pop(),
                                      );
                                    },
                                    onSuccess: () {
                                      context.showToast(context.localization.reviewSubmitted);
                                    },
                                  );
                            } finally {
                              isSubmitting.value = false;
                            }
                          },
                        ),
                ),
              ],
            ],
          ),

          const Gap(AppDimensions.marginOrPadding16),

          // Right: Content Column
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                // Title Text
                Text(
                  context.localization.reviewRequestMessage,
                  style: context.theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF374151),
                  ),
                  textAlign: TextAlign.right,
                ),

                const Gap(AppDimensions.marginOrPadding08),

                // Rating Stars
                RatingBar.builder(
                  initialRating: rating.value,
                  minRating: 1,
                  direction: Axis.horizontal,
                  allowHalfRating: false,
                  itemCount: 5,
                  itemSize: 24,
                  unratedColor: Colors.grey.shade200,
                  itemBuilder: (context, _) => const Icon(
                    Icons.star_rounded,
                    color: Color(0xFFFFC107), // Gold
                  ),
                  onRatingUpdate: (value) {
                    rating.value = value;
                  },
                ),

                if (rating.value > 0) ...[
                  const Gap(AppDimensions.marginOrPadding12),

                  // Optional Review TextField
                  TextField(
                    controller: commentController,
                    textAlign: TextAlign.right,
                    decoration: InputDecoration(
                      hintText: 'اكتب نص المراجعة (اختياري)',
                      hintStyle: context.theme.textTheme.bodySmall?.copyWith(
                        color: Colors.grey.shade400,
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: AppDimensions.marginOrPadding16,
                        vertical: AppDimensions.marginOrPadding08,
                      ),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(AppDimensions.radius24),
                        borderSide: BorderSide(color: Colors.grey.shade200),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(AppDimensions.radius24),
                        borderSide: BorderSide(color: Colors.grey.shade200),
                      ),
                    ),
                    style: context.theme.textTheme.bodyMedium,
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
