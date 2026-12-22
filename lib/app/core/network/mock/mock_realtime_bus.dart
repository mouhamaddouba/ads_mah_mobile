import 'dart:async';

/// Tiny in-process event bus between the mock GraphQL resolver and the mock realtime service.
abstract class MockRealtimeBus {
  static final _controller = StreamController<Map<String, dynamic>>.broadcast();

  static Stream<Map<String, dynamic>> get stream => _controller.stream;

  static void emit(Map<String, dynamic> event) {
    if (!_controller.isClosed) {
      _controller.add(event);
    }
  }
}
