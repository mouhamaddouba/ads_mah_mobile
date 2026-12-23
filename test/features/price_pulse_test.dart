import 'package:ads_mah_mobile/app/features/ads/domain/entities/ad.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ad_price_pulse/models/ad_price_pulse.dart';
import 'package:ads_mah_mobile/app/features/categories/domain/entities/category.dart';
import 'package:flutter_test/flutter_test.dart';

Ad _ad(int id, int? price, {int categoryId = 101, List<Ad> relevant = const []}) => Ad(
      id: id,
      priceText: price?.toString(),
      category: Category(id: categoryId, title: 'c$categoryId'),
      relevantAds: relevant,
    );

void main() {
  group('AdPricePulse.fromPrices', () {
    test('needs a positive price', () {
      expect(AdPricePulse.fromPrices(price: null, comparablePrices: [1, 2, 3]), isNull);
      expect(AdPricePulse.fromPrices(price: 0, comparablePrices: [1, 2, 3]), isNull);
    });

    test('needs at least three positive comparables', () {
      expect(AdPricePulse.fromPrices(price: 100, comparablePrices: [90, 110]), isNull);
      expect(AdPricePulse.fromPrices(price: 100, comparablePrices: [90, 110, 0, null]), isNull);
      expect(AdPricePulse.fromPrices(price: 100, comparablePrices: [90, 110, 120]), isNotNull);
    });

    test('median of an odd and an even sample', () {
      expect(AdPricePulse.fromPrices(price: 100, comparablePrices: [300, 100, 200])!.median, 200);
      expect(AdPricePulse.fromPrices(price: 100, comparablePrices: [400, 100, 200, 300])!.median, 250);
    });

    test('verdict uses ±12% around the median', () {
      AdPricePulseVerdict verdictOf(int price) => AdPricePulse.fromPrices(price: price, comparablePrices: [90, 100, 110])!.verdict;
      expect(verdictOf(87), AdPricePulseVerdict.below);
      expect(verdictOf(88), AdPricePulseVerdict.typical);
      expect(verdictOf(100), AdPricePulseVerdict.typical);
      expect(verdictOf(112), AdPricePulseVerdict.typical);
      expect(verdictOf(113), AdPricePulseVerdict.above);
    });

    test('track covers the comparables and the ad itself', () {
      final cheap = AdPricePulse.fromPrices(price: 50, comparablePrices: [100, 200, 300])!;
      expect(cheap.min, 50);
      expect(cheap.max, 300);
      expect(cheap.position, 0);
      expect(cheap.medianPosition, closeTo(0.6, 1e-9));

      final pricey = AdPricePulse.fromPrices(price: 500, comparablePrices: [100, 200, 300])!;
      expect(pricey.max, 500);
      expect(pricey.position, 1);
      expect(pricey.deltaFromMedian, closeTo(1.5, 1e-9));
    });

    test('flat market puts everything in the middle', () {
      final pulse = AdPricePulse.fromPrices(price: 100, comparablePrices: [100, 100, 100])!;
      expect(pulse.position, 0.5);
      expect(pulse.medianPosition, 0.5);
      expect(pulse.verdict, AdPricePulseVerdict.typical);
    });
  });

  group('AdPricePulse.fromAd', () {
    test('uses the same category when it has enough ads', () {
      final ad = _ad(1, 285, relevant: [
        _ad(2, 340),
        _ad(3, 98),
        _ad(4, 410),
        _ad(5, 26, categoryId: 102),
      ],);
      final pulse = AdPricePulse.fromAd(ad)!;
      expect(pulse.scope, AdPricePulseScope.category);
      expect(pulse.sampleSize, 3);
      expect(pulse.median, 340);
      expect(pulse.verdict, AdPricePulseVerdict.below);
    });

    test('falls back to every relevant ad', () {
      final ad = _ad(12, 165, categoryId: 301, relevant: [
        _ad(13, 142, categoryId: 301),
        _ad(14, 39, categoryId: 301),
        _ad(15, 180, categoryId: 302),
        _ad(16, 210, categoryId: 302),
      ],);
      final pulse = AdPricePulse.fromAd(ad)!;
      expect(pulse.scope, AdPricePulseScope.relevant);
      expect(pulse.sampleSize, 4);
      expect(pulse.median, 161);
      expect(pulse.verdict, AdPricePulseVerdict.typical);
    });

    test('fallback ignores prices on another scale (rentals next to sales)', () {
      final ad = _ad(7, 1250000000, categoryId: 201, relevant: [
        _ad(8, 420000000, categoryId: 201),
        _ad(9, 3500000, categoryId: 202),
        _ad(10, 1200000, categoryId: 202),
        _ad(11, 650000000, categoryId: 203),
      ],);
      expect(AdPricePulse.fromAd(ad), isNull);

      final withMore = _ad(7, 1250000000, categoryId: 201, relevant: [
        _ad(8, 420000000, categoryId: 201),
        _ad(9, 3500000, categoryId: 202),
        _ad(11, 650000000, categoryId: 203),
        _ad(12, 900000000, categoryId: 203),
      ],);
      final pulse = AdPricePulse.fromAd(withMore)!;
      expect(pulse.scope, AdPricePulseScope.relevant);
      expect(pulse.comparables, [420000000, 650000000, 900000000]);
    });

    test('ignores the ad itself and unpriced ads, hidden when too few', () {
      final ad = _ad(1, 100, relevant: [_ad(1, 100), _ad(2, null), _ad(3, 0), _ad(4, 120), _ad(5, 90)]);
      expect(AdPricePulse.fromAd(ad), isNull);
    });

    test('hidden for a free ad', () {
      final ad = _ad(1, null, relevant: [_ad(2, 1), _ad(3, 2), _ad(4, 3)]);
      expect(AdPricePulse.fromAd(ad), isNull);
    });
  });
}
