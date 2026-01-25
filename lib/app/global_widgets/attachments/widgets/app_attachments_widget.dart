import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/int_extensions.dart';
import 'package:ads_mah_mobile/app/features/medias/domain/entities/media.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/values/app_dimensions.dart';
import '../../../features/generic/file_picker_sheet/file_picker_sheet_view.dart';
import '../../../routing/app_router_utils.dart';
import '../../app_default_dialog_widget.dart';
import '../providers/attachments_controller_provider.dart';
import '../view_models/attachments_view_model.dart';
import 'app_attachment_widget.dart';

class AppAttachmentsWidget extends HookConsumerWidget {
  final String? label;
  final bool withPhotoCamera;
  final bool withPhotoGallery;
  final bool withVideoCamera;
  final bool withVideoGallery;
  final bool withAudioFile;
  final bool withAudioRecorder;
  final bool withFile;

  final List<Media> medias;
  final bool isEnabled;
  final bool isForeDeleteEnabled;
  final Function(
    List<Media> medias,
  )? onChanged;

  final bool isFromRemote;
  final bool withCropping;

  const AppAttachmentsWidget({
    super.key,
    this.label,
    this.withPhotoCamera = true,
    this.withPhotoGallery = true,
    this.withVideoCamera = false,
    this.withVideoGallery = false,
    this.withAudioFile = false,
    this.withAudioRecorder = false,
    this.withFile = false,
    this.medias = const [],
    this.isEnabled = true,
    this.isForeDeleteEnabled = false,
    this.onChanged,
    required this.isFromRemote,
    this.withCropping = true,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final attachmentsViewModelState = useState<AttachmentsViewModel>(
      AttachmentsViewModel.defaultObj(),
    );

    final mediasState = useState<List<Media>>(
      [
        ...medias,
      ],
    );

    return AppLabelValueWidget(
      label: label ?? context.localization.attachments,
      valueWidget: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Info
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Add
              AppIconButtonWidget(
                iconData: Icons.add,
                color: isEnabled ? null : context.disabledColor,
                onTap: !isEnabled || attachmentsViewModelState.value.isUploading
                    ? null
                    : () async {
                        await context.showAppModalBottomSheet(
                          isScrollControlled: false,
                          widget: FilePickerSheetView(
                            withPhotoCamera: withPhotoCamera,
                            withPhotoGallery: withPhotoGallery,
                            withVideoCamera: withVideoCamera,
                            withVideoGallery: withVideoGallery,
                            withAudioFile: withAudioFile,
                            withAudioRecorder: withAudioRecorder,
                            withFile: withFile,
                            withCropping: withCropping,
                            onFilesSelected: (
                              List<XFile> files,
                            ) async {
                              final controller = ref.read(
                                attachmentsControllerProvider.notifier,
                              );

                              await controller.upload(
                                files: files,
                                onSuccess: (
                                  Media media,
                                ) {
                                  attachmentsViewModelState.value = attachmentsViewModelState.value.copyWith(
                                    isUploading: false,
                                    sent: 0,
                                    total: 0,
                                  );

                                  mediasState.value = [
                                    ...mediasState.value,
                                    media,
                                  ];

                                  onChanged?.call(
                                    [
                                      ...mediasState.value,
                                    ],
                                  );
                                },
                                onSendProgress: (
                                  int sent,
                                  int total,
                                ) async {
                                  attachmentsViewModelState.value = attachmentsViewModelState.value.copyWith(
                                    isUploading: true,
                                    sent: sent,
                                    total: total,
                                  );
                                },
                                onFailure: (
                                  String message,
                                  DialogTypeEnum dialogTypeEnum,
                                ) async {
                                  attachmentsViewModelState.value = attachmentsViewModelState.value.copyWith(
                                    isUploading: false,
                                    sent: 0,
                                    total: 0,
                                  );

                                  await context.showAlertDialog(
                                    message: message,
                                    dialogTypeEnum: dialogTypeEnum,
                                    onOk: () {
                                      AppRouterUtils.router.pop();
                                    },
                                  );
                                },
                              );
                            },
                          ),
                        );
                      },
              ),

              // Progress
              if (attachmentsViewModelState.value.isUploading)
                Row(
                  children: [
                    // Space
                    const Gap(
                      AppDimensions.marginOrPadding10,
                    ),

                    // Progress
                    AppProgressWidget(
                      size: AppDimensions.spinSize24,
                    ),

                    // Space
                    const Gap(
                      AppDimensions.marginOrPadding10,
                    ),

                    // Sent
                    AppTextWidget(
                      attachmentsViewModelState.value.sent.humanReadableSize(),
                    ),

                    // Total
                    AppTextWidget(
                      ' / ',
                    ),

                    // Total
                    AppTextWidget(
                      attachmentsViewModelState.value.total.humanReadableSize(),
                    ),

                    // Space
                    const Gap(
                      AppDimensions.marginOrPadding10,
                    ),

                    // Percentage
                    // AppPercentIndicatorWidget(
                    //   percent: percent.toDouble(),
                    //   radius: AppDimensions.spinSize16,
                    // ),
                  ],
                ),
            ],
          ),

          // Space
          if (mediasState.value.isNotEmpty)
            Gap(
              AppDimensions.marginOrPadding10,
            ),

          // Medias
          Wrap(
            direction: Axis.horizontal,
            spacing: AppDimensions.marginOrPadding10,
            runSpacing: AppDimensions.marginOrPadding10,
            children: [
              for (var index = 0; index < mediasState.value.length; ++index)
                AppAttachmentWidget(
                  media: mediasState.value[index],
                  isEnabled: isEnabled,
                  isForeDeleteEnabled: isForeDeleteEnabled,
                  onChanged: (
                    Media media,
                  ) {},
                  onDeleted: (
                    Media media,
                  ) {
                    final updatedMedias = List<Media>.from(
                      mediasState.value,
                    )..removeWhere(
                        (element) => element.id == media.id,
                      );

                    mediasState.value = [
                      ...updatedMedias,
                    ];

                    onChanged?.call(
                      [
                        ...mediasState.value,
                      ],
                    );
                  },
                  isFromRemote: isFromRemote,
                ),
            ],
          ),
        ],
      ),
    );
  }
}
