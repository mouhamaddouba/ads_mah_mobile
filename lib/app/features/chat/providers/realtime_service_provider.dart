import 'package:ads_mah_mobile/app/features/chat/data/services/pusher_realtime_service.dart';
import 'package:ads_mah_mobile/app/features/chat/domain/services/i_realtime_service.dart';
import 'package:ads_mah_mobile/app/graph_ql/graph_ql_service_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

final realtimeServiceProvider = Provider<IRealtimeService>(
  (
    ref,
  ) {
    return PusherRealtimeService(
      graphQLService: ref.read(
        graphQLServiceProvider,
      ),
    );
  },
);
