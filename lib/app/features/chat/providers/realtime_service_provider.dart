import 'package:ads_mah_mobile/app/core/values/constants/app_urls.dart';
import 'package:ads_mah_mobile/app/features/chat/data/services/pusher_realtime_service.dart';
import 'package:ads_mah_mobile/app/features/chat/domain/services/i_realtime_service.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

final realtimeServiceProvider = Provider<IRealtimeService>(
  (
    ref,
  ) {
    final serverUri = Uri.parse(
      AppUrls.serverUrl,
    );
    final isSecure = serverUri.scheme == 'https';

    /*
    REVERB_APP_ID=543024
    REVERB_APP_KEY=OeSjW5SpZCDQy3zSt5Ma
    REVERB_APP_SECRET=jw6vHfjfZq9EqiMIVkX4MFrcU4Nn1faY
    REVERB_HOST=socket.tarboosh.cloud
    REVERB_PORT=8090
    REVERB_SERVER_HOST=0.0.0.0
    REVERB_SERVER_PORT=8080
    REVERB_SCHEME=https
     */

    return PusherRealtimeService(
      appKey: 'OeSjW5SpZCDQy3zSt5Ma',
      host: 'socket.tarboosh.cloud',
      port: 8090,
      authEndpoint: '${AppUrls.serverUrl}/broadcasting/auth',
      useTLS: isSecure,
    );
  },
);
