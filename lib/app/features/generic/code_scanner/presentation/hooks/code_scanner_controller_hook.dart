import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../providers/code_scanner_controller_provider.dart';

MobileScannerController useCodeScannerController({
  required WidgetRef ref,
}) {
  return use(
    _CodeScannerControllerHook(
      ref: ref,
    ),
  );
}

class _CodeScannerControllerHook extends Hook<MobileScannerController> {
  final WidgetRef ref;

  const _CodeScannerControllerHook({
    required this.ref,
  });

  @override
  HookState<MobileScannerController, Hook<MobileScannerController>> createState() => _CodeScannerControllerHookState();
}

class _CodeScannerControllerHookState extends HookState<MobileScannerController, _CodeScannerControllerHook> {
  late final MobileScannerController _scannerController;

  @override
  void initHook() {
    super.initHook();
    _scannerController = MobileScannerController();
    _scannerController.addListener(
      listener,
    );
  }

  @override
  MobileScannerController build(BuildContext context) {
    refListen();

    return _scannerController;
  }

  @override
  void didUpdateHook(_CodeScannerControllerHook oldHook) {
    super.didUpdateHook(
      oldHook,
    );
  }

  @override
  void dispose() {
    _scannerController.removeListener(
      listener,
    );
    _scannerController.dispose();

    'CodeScannerControllerHook dispose'.log();

    super.dispose();
  }

  void refListen() {
    refListenTorchState();
    refListenCameraFacing();
  }

  void refListenTorchState() {
    hook.ref.listen(
      codeScannerControllerProvider.select(
        (value) => value.isFlashOn,
      ),
      (bool? previous, bool? next) {
        _scannerController.toggleTorch();
      },
    );
  }

  void refListenCameraFacing() {
    hook.ref.listen(
      codeScannerControllerProvider.select(
        (value) => value.isFrontCamera,
      ),
      (bool? previous, bool? next) {
        _scannerController.switchCamera();
      },
    );
  }

  void listener() {}
}
