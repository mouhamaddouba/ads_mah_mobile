import 'package:ads_mah_mobile/app/core/network/mock/app_mock_config.dart';
import 'package:ads_mah_mobile/app/features/chat/data/services/mock_realtime_service.dart';
import 'package:ads_mah_mobile/app/features/chat/data/services/pusher_realtime_service.dart';
import 'package:ads_mah_mobile/app/features/chat/domain/services/i_realtime_service.dart';
import 'package:ads_mah_mobile/app/graph_ql/graph_ql_service_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

final realtimeServiceProvider = Provider<IRealtimeService>(
  (
    ref,
  ) {
    if (AppMockConfig.useMockApi) {
      return MockRealtimeService();
    }

    return PusherRealtimeService(
      graphQLService: ref.read(
        graphQLServiceProvider,
      ),
    );
  },
);
