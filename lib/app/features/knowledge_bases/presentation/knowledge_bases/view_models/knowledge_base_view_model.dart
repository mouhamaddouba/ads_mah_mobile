import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:ads_mah_mobile/app/features/@base/presentation/mock_view_model.dart';

import '../../../domain/entities/knowledge_base.dart';

class KnowledgeBaseViewModel extends MockViewModel<KnowledgeBaseViewModel> {
  final KnowledgeBase data;

  KnowledgeBaseViewModel({
    required this.data,
  });

  @override
  KnowledgeBaseViewModel createDefaultObj() => KnowledgeBaseViewModel.defaultObj();

  factory KnowledgeBaseViewModel.defaultObj() => KnowledgeBaseViewModel(
        data: KnowledgeBase.defaultObj().copyWith(
          title: AppConstants.defaultShortString,
          content: AppConstants.defaultLongString,
        ),
      );
}
