import '../../../domain/entities/ad.dart';

/// Where an ad's price sits compared with the usual price of similar ads.
enum AdPricePulseVerdict {
  /// More than [AdPricePulse.threshold] below the median.
  below,

  /// Within [AdPricePulse.threshold] of the median.
  typical,

  /// More than [AdPricePulse.threshold] above the median.
  above,
}

/// Which comparables were used.
enum AdPricePulseScope {
  /// Ads of the exact same category.
  category,

  /// Not enough ads in the exact category: all the relevant ads the backend returned
  /// (same category first, then sibling categories).
  relevant,
}

/// "Price pulse": compares an ad's price with the prices of comparable ads.
///
/// Pure Dart, no Flutter: the widget only paints what this class computes.
class AdPricePulse {
  /// Relative distance from the median under which a price counts as typical (±12%).
  static const threshold = 0.12;

  /// Fewer comparables than this and the comparison is not meaningful.
  static const minComparables = 3;

  /// In the fallback scope, comparables more than this many times cheaper or pricier are ignored.
  static const fallbackScale = 5;

  final int price;
  final int min;
  final int max;
  final double median;
  final AdPricePulseScope scope;

  /// Positive comparable prices, sorted ascending.
  final List<int> comparables;

  int get sampleSize => comparables.length;

  const AdPricePulse._({
    required this.price,
    required this.min,
    required this.max,
    required this.median,
    required this.scope,
    required this.comparables,
  });

  /// Signed distance from the median, as a fraction of it (-0.2 is 20% cheaper).
  double get deltaFromMedian => median == 0 ? 0 : (price - median) / median;

  AdPricePulseVerdict get verdict {
    final delta = deltaFromMedian;
    if (delta < -threshold) return AdPricePulseVerdict.below;
    if (delta > threshold) return AdPricePulseVerdict.above;
    return AdPricePulseVerdict.typical;
  }

  /// Position of this ad's price on the min..max track, 0 to 1.
  double get position => positionOf(price);

  /// Position of the median on the min..max track, 0 to 1.
  double get medianPosition => positionOf(median);

  /// Start and end of the "typical" band on the track, 0 to 1.
  double get typicalStart => positionOf(median * (1 - threshold));

  double get typicalEnd => positionOf(median * (1 + threshold));

  /// Position of any price on the min..max track, 0 to 1.
  double positionOf(num value) {
    if (max == min) return 0.5;
    return ((value - min) / (max - min)).clamp(0.0, 1.0);
  }

  /// Computes the pulse from raw prices. Returns null when [price] is missing or not positive,
  /// or when fewer than [minComparables] positive comparable prices remain.
  static AdPricePulse? fromPrices({
    required int? price,
    required Iterable<int?> comparablePrices,
    AdPricePulseScope scope = AdPricePulseScope.category,
  }) {
    if (price == null || price <= 0) return null;
    final prices = comparablePrices.whereType<int>().where((p) => p > 0).toList()..sort();
    if (prices.length < minComparables) return null;

    final middle = prices.length ~/ 2;
    final median = prices.length.isOdd ? prices[middle].toDouble() : (prices[middle - 1] + prices[middle]) / 2;

    // The track covers the comparables and this ad, so the marker is always on it
    final low = prices.first < price ? prices.first : price;
    final high = prices.last > price ? prices.last : price;

    return AdPricePulse._(
      price: price,
      min: low,
      max: high,
      median: median,
      scope: scope,
      comparables: List.unmodifiable(prices),
    );
  }

  /// Computes the pulse of [ad] against its `relevantAds`.
  ///
  /// Uses the ads of the exact same category when there are enough of them, otherwise falls back
  /// to every relevant ad (the backend already limits them to the same family of categories) whose
  /// price is on the same scale (within [fallbackScale] times either way).
  static AdPricePulse? fromAd(Ad ad) {
    final relevant = (ad.relevantAds ?? const <Ad>[]).where((other) => other.id != ad.id).toList();
    final categoryId = ad.category?.id;

    if (categoryId != null) {
      final sameCategory = relevant.where((other) => other.category?.id == categoryId).map((other) => other.price);
      final pulse = fromPrices(price: ad.price, comparablePrices: sameCategory);
      if (pulse != null) return pulse;
    }

    // Sibling categories can live on another scale (rentals next to sales, parts next to cars):
    // only keep the ones within [fallbackScale] times this ad's price either way
    final price = ad.price;
    if (price == null || price <= 0) return null;
    return fromPrices(
      price: price,
      comparablePrices: relevant.map((other) => other.price).whereType<int>().where((p) => p * fallbackScale >= price && p <= price * fallbackScale),
      scope: AdPricePulseScope.relevant,
    );
  }
}
