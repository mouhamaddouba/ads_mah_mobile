import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../application/services/metadata_service.dart';

final metadataServiceProvider = Provider.autoDispose<MetadataService>(
  (ref) {
    return MetadataService.getInstance(
      ref: ref,
    );
  },
);
