import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

extension AdsFilterRouting on BuildContext {
  // Future<Map<int, bool>?> toAdDetails({
  //   required int adId,
  // }) async {
  //   final result = await pushNamed<Map<int, bool>>(
  //     AppRouterEnum.adDetails.name,
  //     pathParameters: {
  //       AppRouterKeys.adId: adId.toString(),
  //     },
  //   );
  //
  //   return result;
  // }
}

extension AdsFilterRoutingRef on Ref {
  // Future<Map<int, bool>?> toAdDetails({
  //   required int adId,
  // }) async {
  //   final result = await router.pushNamed<Map<int, bool>>(
  //     AppRouterEnum.adDetails.name,
  //     pathParameters: {
  //       AppRouterKeys.adId: adId.toString(),
  //     },
  //   );
  //
  //   return result;
  // }
}