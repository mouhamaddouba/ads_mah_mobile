import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Routing extensions for chat details navigation.
extension ChatDetailsRoutingContext on BuildContext {
  /// Navigate back to chat list.
  void chatDetailsToChat() {
    pop();
  }
}
