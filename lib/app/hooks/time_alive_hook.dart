import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

void useTimeAlive() {
  return use(
    const _TimeAliveHook(),
  );
}

class _TimeAliveHook extends Hook<void> {
  const _TimeAliveHook();

  @override
  HookState<void, Hook<void>> createState() => _TimeAliveHookState();
}

class _TimeAliveHookState extends HookState<void, _TimeAliveHook> {
  late final DateTime startDateTime;

  _TimeAliveHookState() : super();

  @override
  void initHook() {
    super.initHook();

    startDateTime = DateTime.now();
  }

  @override
  void build(BuildContext context) {}

  @override
  void dispose() {
    final endDateTime = DateTime.now().difference(
      startDateTime,
    );

    super.dispose();
  }
}
