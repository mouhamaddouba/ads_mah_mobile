import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../knowledge_bases_controller.dart';
import '../ui/knowledge_bases_ui_state.dart';

final knowledgeBasesControllerProvider = NotifierProvider.autoDispose<KnowledgeBasesController, KnowledgeBasesUiState>(
  () {
    return KnowledgeBasesController();
  },
);
