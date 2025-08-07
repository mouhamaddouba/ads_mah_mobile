class AttachmentsViewModel {
  final bool isUploading;
  final int sent;
  final int total;

  const AttachmentsViewModel({
    required this.isUploading,
    required this.sent,
    required this.total,
  });

  const AttachmentsViewModel.defaultObj()
      : this(
          isUploading: false,
          sent: 0,
          total: 0,
        );

  AttachmentsViewModel copyWith({
    bool? isUploading,
    int? sent,
    int? total,
  }) =>
      AttachmentsViewModel(
        isUploading: isUploading ?? this.isUploading,
        sent: sent ?? this.sent,
        total: total ?? this.total,
      );
}
