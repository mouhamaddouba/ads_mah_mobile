import 'package:flutter/material.dart';

@immutable
class UsersInfoUiState {
  final Set<int> currentFollowedUserIdsBeingFollowToggled;

  const UsersInfoUiState({
    required this.currentFollowedUserIdsBeingFollowToggled,
  });

  UsersInfoUiState.defaultObj()
      : this(
          currentFollowedUserIdsBeingFollowToggled: {},
        );

  UsersInfoUiState copyWith({
    Set<int>? currentFollowedUserIdsBeingFollowToggled,
  }) =>
      UsersInfoUiState(
        currentFollowedUserIdsBeingFollowToggled:
            currentFollowedUserIdsBeingFollowToggled ?? this.currentFollowedUserIdsBeingFollowToggled,
      );
}