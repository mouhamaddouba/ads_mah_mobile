import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';

/// Turns the image uri a chat carries into something AppImageWidget can draw.
///
/// Illustrated covers (`cover:<categoryId>:<seed>`) and absolute urls are kept as they are,
/// relative server paths get the storage prefix.
String? chatImagePath(String? uri) {
  if (uri == null) return null;
  final value = uri.trim();
  if (value.isEmpty) return null;
  if (value.startsWith('cover:') || value.startsWith('http://') || value.startsWith('https://')) {
    return value;
  }
  return value.toServerUrl;
}
