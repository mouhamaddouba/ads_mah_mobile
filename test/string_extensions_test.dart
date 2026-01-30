import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_urls.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('tr returns same string', () {
    expect('hello'.tr, 'hello');
  });

  test('toPath adds leading slash', () {
    expect('abc'.toPath, '/abc');
  });

  test('hasOnlyWhitespaces behavior', () {
    expect('   '.hasOnlyWhitespaces, true);
    expect(''.hasOnlyWhitespaces, false);
    expect('a '.hasOnlyWhitespaces, false);
  });

  test('toSpaceSeparated groups every 4 chars', () {
    expect('12345678'.toSpaceSeparated(), '1234 5678 ');
  });

  test('removeWhitespace removes spaces', () {
    expect('a b  c'.removeWhitespace(), 'abc');
  });

  test('isArabic detects Arabic letters', () {
    expect('سلام'.isArabic, true);
    expect('hello'.isArabic, false);
  });

  test('addCommaSpace uses appropriate comma', () {
    expect('hello'.addCommaSpace(), 'hello, ');
    expect('مرحبا'.addCommaSpace(), 'مرحبا، ');
  });

  test('take and exceptLastChars', () {
    expect('hello'.take(number: 3), 'hel');
    expect('hello'.exceptLastChars(number: 2), 'hel');
  });

  test('toServerUrl builds url', () {
    expect('file.png'.toServerUrl, '${AppUrls.serverUrl}/storage/file.png');
  });
}
