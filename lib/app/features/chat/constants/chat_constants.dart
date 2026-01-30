final class ChatConstants {
  const ChatConstants._();

  /// Interval to update the current user's last seen status while a chat is open.
  static const activeStatusUpdateIntervalSeconds = 10;

  /// Throttling duration for sending outgoing typing indicators.
  static const typingIndicatorThrottleSeconds = 4;

  /// Time after which the "last sent" typing indicator is reset due to inactivity.
  static const typingIndicatorDebounceSeconds = 2;

  /// Time after which an incoming typing indicator is automatically hidden.
  static const incomingTypingTimeoutSeconds = 5;

  /// Duration for auto-scroll animations in the message list.
  static const autoScrollAnimationDurationMilliseconds = 300;

  /// Threshold in pixels from the top/bottom to trigger fetching more messages.
  static const fetchMoreThreshold = 200.0;

  /// Duration for the typing indicator animation (fade/bounce).
  static const typingIndicatorAnimationDurationMilliseconds = 1000;

  /// Timeout for establishing a realtime connection.
  static const realtimeConnectionTimeoutSeconds = 60;
}
