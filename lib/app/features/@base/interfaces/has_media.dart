import 'package:ads_mah_mobile/app/features/medias/domain/entities/media.dart';

import '../../medias/data/models/local/media_entity.dart';

abstract class HasMedia<T extends Media?> {
  List<T> get medias;
}

abstract class HasMediaEntity<T extends MediaEntity?> {
  List<T> get medias;
}

abstract class HasImageMediaEntity<T extends MediaEntity?> {
  List<T?> get images;
}
