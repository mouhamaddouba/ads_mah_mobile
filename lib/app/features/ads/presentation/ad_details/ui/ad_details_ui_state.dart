import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:ads_mah_mobile/app/features/auth/domain/entities/auth_user_data.dart';
import 'package:flutter/material.dart';

import '../../../core/values/enums/ad_complaint_reason_enum.dart';
import '../../../core/values/enums/ad_complaint_specific_reason_enum.dart';
import '../../../core/values/enums/ad_details/ad_details_complaint_step_enum.dart';
import '../view_models/ad_details_view_model.dart';

@immutable
class AdDetailsUiState {
  final AuthUserData? currentUser;
  final bool isLoadingAdDetailsViewModel;
  final AdDetailsViewModel viewModel;
  final bool isAdBeingFavoriteToggled;
  final bool isAdFavorited;

  final AdDetailsComplaintStepEnum complaintStep;
  final AdComplaintReasonEnum complaintReason;
  final AdComplaintSpecificReasonEnum complaintSpecificReason;
  final String complaintAdditionalInfo;
  final bool isSendingComplaint;

  bool get isComplaintAdditionalInfoValid => complaintAdditionalInfo.isNotNullOrEmpty;

  const AdDetailsUiState({
    required this.currentUser,
    required this.isLoadingAdDetailsViewModel,
    required this.viewModel,
    required this.isAdBeingFavoriteToggled,
    required this.isAdFavorited,
    required this.complaintStep,
    required this.complaintReason,
    required this.complaintSpecificReason,
    required this.complaintAdditionalInfo,
    required this.isSendingComplaint,
  });

  AdDetailsUiState.defaultObj()
      : this(
          currentUser: null,
          isLoadingAdDetailsViewModel: true,
          viewModel: AdDetailsViewModel.defaultObj(),
          isAdBeingFavoriteToggled: false,
          isAdFavorited: false,
          complaintStep: AdDetailsComplaintStepEnum.values.first,
          complaintReason: AdComplaintReasonEnum.values.first,
          complaintSpecificReason: AdComplaintSpecificReasonEnum.values.first,
          complaintAdditionalInfo: '',
          isSendingComplaint: false,
        );

  AdDetailsUiState copyWith({
    AuthUserData? currentUser,
    bool? isLoadingAdDetailsViewModel,
    AdDetailsViewModel? viewModel,
    bool? isAdBeingFavoriteToggled,
    bool? isAdFavorited,
    AdDetailsComplaintStepEnum? complaintStep,
    AdComplaintReasonEnum? complaintReason,
    AdComplaintSpecificReasonEnum? complaintSpecificReason,
    String? complaintAdditionalInfo,
    bool? isSendingComplaint,
  }) =>
      AdDetailsUiState(
        currentUser: currentUser ?? this.currentUser,
        isLoadingAdDetailsViewModel: isLoadingAdDetailsViewModel ?? this.isLoadingAdDetailsViewModel,
        viewModel: viewModel ?? this.viewModel,
        isAdBeingFavoriteToggled: isAdBeingFavoriteToggled ?? this.isAdBeingFavoriteToggled,
        isAdFavorited: isAdFavorited ?? this.isAdFavorited,
        complaintStep: complaintStep ?? this.complaintStep,
        complaintReason: complaintReason ?? this.complaintReason,
        complaintSpecificReason: complaintSpecificReason ?? this.complaintSpecificReason,
        complaintAdditionalInfo: complaintAdditionalInfo ?? this.complaintAdditionalInfo,
        isSendingComplaint: isSendingComplaint ?? this.isSendingComplaint,
      );
}